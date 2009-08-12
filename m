Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbDZk-0001JH-6w
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 09:09:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbDZg-0001IO-F7
	for grub-devel@gnu.org; Wed, 12 Aug 2009 09:09:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbDZc-0001HN-Rn
	for grub-devel@gnu.org; Wed, 12 Aug 2009 09:09:02 -0400
Received: from [199.232.76.173] (port=50278 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbDZc-0001H9-1g
	for grub-devel@gnu.org; Wed, 12 Aug 2009 09:09:00 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:37791)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MbDZb-0003rn-Hb
	for grub-devel@gnu.org; Wed, 12 Aug 2009 09:08:59 -0400
Received: by fg-out-1718.google.com with SMTP id l27so736437fgb.7
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 06:08:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=/oZQ/FACK22pE+86tCyxyhD9YHBCU1VxY/fB8VH09Vs=;
	b=iF+m01ijbk3cwtIBBo1apSe8nJpWKNFDYub+dBkosCPmc6mOZ9TsF/IxhAJQChD+4F
	ZgsekjaLvIfhcLUmb/rcsTT53vNX/1lz3H3S6D3oXOWYua+QmtZcsNjVw4bMq9YZr2la
	McCkZyMoBpbEd7gI/vqzPRG/4MMh6L+y8tDTU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=s7qeEQcd8Uu7GwNSE30Up4+28wQqyXL7oOw9ZWv2scYHMpUTAf3woCoYiTcOiOVCba
	4MqoR3hCohilCQbfzWRxVqWoYj8su/8kR21fhLLkipfKRPQAQsjrN2RjEQtMpCh99Dok
	LCte7RRDCpPbPbhmkYJbrTq+JBnEquAX0DWzQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.87.20.37 with SMTP id x37mr65492fgi.22.1250082538425; Wed, 12 
	Aug 2009 06:08:58 -0700 (PDT)
In-Reply-To: <d7ead6de0908100810s38cc259q680041012057ca09@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0908010810j2f3e08d7w799b1e3f8a2e41ec@mail.gmail.com>
	<d7ead6de0908010903h6d541ee6o9676cafc85d155ce@mail.gmail.com>
	<d7ead6de0908021501ua94438ayef06861e930b5817@mail.gmail.com>
	<a5d587fb0908090455m6b8ccab1i72dcfba681b64150@mail.gmail.com>
	<d7ead6de0908100536o1755c775ra6d6e3d456f524d6@mail.gmail.com>
	<a5d587fb0908100634v4932c3d1s9e4f061845f16dce@mail.gmail.com>
	<d7ead6de0908100711i1bf09dbai6e120ca122f8e3bd@mail.gmail.com>
	<a5d587fb0908100738y7bb7c742k1d5a6f3000bc11a8@mail.gmail.com>
	<d7ead6de0908100810s38cc259q680041012057ca09@mail.gmail.com>
Date: Wed, 12 Aug 2009 15:08:58 +0200
X-Google-Sender-Auth: ec11d62e1d24858c
Message-ID: <a5d587fb0908120608g6b9a5d9bj56a7fd48a121ff27@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 12 Aug 2009 13:09:06 -0000

2009/8/10 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Mon, Aug 10, 2009 at 4:38 PM, Michal Suchanek<hramrach@centrum.cz> wrote:
>> Yes, but set_viewport works on the active target. You create an
>> offscreen target and set it as the active target and want to set the
>> viewport on it. Depending on its size this function either needlessly
>> limits you to the current screen mode or allows illegal viewport to be
>> set.
>>
>> It simply compares apples and oranges.
>>
> Fixed in repo. New patch is coming after testing

Does not build.

Otherwise it works as expected. I can build a rescue CD with gfxterm
and a lame background image.

Thanks

Michal

diff --git a/video/fb/video_fb.c b/video/fb/video_fb.c
index ac9eb4b..f97d7ac 100644
--- a/video/fb/video_fb.c
+++ b/video/fb/video_fb.c
@@ -160,23 +160,23 @@ grub_video_fb_set_viewport (unsigned int x,
unsigned int y,
 {
   /* Make sure viewport is withing screen dimensions.  If viewport was set
      to be out of the region, mark its size as zero.  */
-  if (x > render_target->mode_info.x_resolution)
+  if (x > render_target->mode_info.width)
     {
       x = 0;
       width = 0;
     }

-  if (y > render_target->mode_info.y_resolution)
+  if (y > render_target->mode_info.height)
     {
       y = 0;
       height = 0;
     }

-  if (x + width > render_target->mode_info.x_resolution)
-    width = render_target->mode_info.x_resolution - x;
+  if (x + width > render_target->mode_info.width)
+    width = render_target->mode_info.width - x;

-  if (y + height > render_target->mode_info.y_resolution)
-    height = render_target->mode_info.y_resolution - y;
+  if (y + height > render_target->mode_info.height)
+    height = render_target->mode_info.height - y;

   render_target->viewport.x = x;
   render_target->viewport.y = y;


