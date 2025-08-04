import 'package:chigua_app/app/api/api.dart';
import 'package:get/get.dart';
import 'package:chigua_app/app/model/community/community_topic_model.dart';

class TopicDetailPageController extends GetxController {
  bool _requesting = false;
  var communityTopic = CommunityTopicModel.fromJson({}).obs;
  var topic = ''.obs;
  var topicId = ''.obs;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      topic.value = Get.parameters['name'] ?? '';
      topicId.value = Get.parameters['topicId'] ?? '';
      getTopicInfo(topicId.value);
    }
    super.onInit();
  }

  Future getTopicInfo(String topic) async {
    final result = await Api.getTopicInfo(
      topicId: topicId.value,
    );

    if (result != null) {
      communityTopic.value = result;
    }
  }

  Future topicSubscribe() async {
    if (_requesting) {
      return;
    }
    _requesting = true;

    final result = await Api.topicSubscribe(
        id: topicId.value, isFavorite: communityTopic.value.isFavorites!);
    _requesting = false;
    if (result) {
      bool isFavorite = communityTopic.value.isFavorites!;
      communityTopic.update((topic) {
        topic?.isFavorites = !isFavorite;
      });
      communityTopic.refresh();
    }
  }
}
