Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTFex-0000mv-SD
	for mharc-grub-devel@gnu.org; Tue, 21 Jul 2009 09:45:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTFew-0000mk-5p
	for grub-devel@gnu.org; Tue, 21 Jul 2009 09:45:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTFer-0000mO-Jv
	for grub-devel@gnu.org; Tue, 21 Jul 2009 09:45:33 -0400
Received: from [199.232.76.173] (port=52987 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTFer-0000mL-E6
	for grub-devel@gnu.org; Tue, 21 Jul 2009 09:45:29 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:35394)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTFeq-0004Lm-Ti
	for grub-devel@gnu.org; Tue, 21 Jul 2009 09:45:29 -0400
Received: by bwz19 with SMTP id 19so3243408bwz.42
	for <grub-devel@gnu.org>; Tue, 21 Jul 2009 06:45:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=+VePpCbaKfEgPkrlTBDMM4nC4AeLkSbKXIu3ukGMr8s=;
	b=ixPupyWpPbxnviOyAWESJmU3xpmqhUhoXBkPCg/dDRhQGSGnhzkNN7WSjK9wQpFB+z
	zvJ270s3xuia2sslYl1Cy7PSlnPsTNzvP0oVZvWqrDOiCyhJHB15TfFSkABbtfeOnhSa
	s7VKifq3il8prhXFXXZ5vlLIU4bG314RNMwLk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=ae7gVcDS+xcGUrLzqJP9XWNfswCCrZh82RPbdg60ll9NhK5JNHsdaWX1OxAI1xTiMj
	Yi2YMFNar4XtxW4vUl2Cr+qIQclIQMFMUE/iGQMYH8l0ceKk1iMAkjMSWzE6K1XRClZT
	KEjbSxh4ukUnLCGJ2axBPE7Y0e55UZmE+arpc=
MIME-Version: 1.0
Received: by 10.204.71.82 with SMTP id g18mr5509310bkj.120.1248183925936; Tue, 
	21 Jul 2009 06:45:25 -0700 (PDT)
Date: Tue, 21 Jul 2009 15:45:25 +0200
Message-ID: <d7ead6de0907210645g58c9b157t1e16dc4b94e96b31@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00504502daac852445046f3777e2
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Support FreeBSD in osdetect.lua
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
X-List-Received-Date: Tue, 21 Jul 2009 13:45:34 -0000

--00504502daac852445046f3777e2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Support FreeBSD on both UFS and ZFS. Requires my zfs.mod for zfs and
my ufs uuid patch for UFS

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--00504502daac852445046f3777e2
Content-Type: text/plain; charset=US-ASCII; name="freebsd_osdetect.diff"
Content-Disposition: attachment; filename="freebsd_osdetect.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxeofyvt0

ZGlmZiAtLWdpdCBhL3V0aWwvb3NkZXRlY3QubHVhIGIvdXRpbC9vc2RldGVjdC5sdWEKaW5kZXgg
MzhhOTA5OS4uMWQwOTUwMCAxMDA2NDQKLS0tIGEvdXRpbC9vc2RldGVjdC5sdWEKKysrIGIvdXRp
bC9vc2RldGVjdC5sdWEKQEAgLTQwLDYgKzQwLDI4IEBAIGZ1bmN0aW9uIGVudW1fZGV2aWNlIChk
ZXZpY2UsIGZzLCB1dWlkKQogICAgIGIxLCBiMiwgYjMsIGI0ID0gc3RyaW5nLm1hdGNoIChzZWNv
bmQsICIoJWQrKSUuPyglZCopLj8oJWQqKSUtPyglZCopIikKICAgICByZXR1cm4gKGExID4gYjEp
IG9yIChhMiA+IGIyKSBvciAoYTMgPiBiMykgb3IgKGE0IDwgYjQpOwogICBlbmQKKyAgbG9jYWwg
ZnVuY3Rpb24gZnJlZWJzZF92YXJpYW50cyAodGl0bGUsIGhlYWRlciwgZm9vdGVyKQorICAgICBu
b3JtYWwgPSAiXG5zZXQgRnJlZUJTRC5hY3BpX2xvYWQ9WUVTIiAuLgorCSJcbnNldCBGcmVlQlNE
LmhpbnQuYWNwaS4wLmRpc2FibGVkPTAiCisgICAgIG5vYWNwaSA9ICJcbnVuc2V0IEZyZWVCU0Qu
YWNwaV9sb2FkIiAuLgorCSJcbnNldCBGcmVlQlNELmhpbnQuYWNwaS4wLmRpc2FibGVkPTEiIC4u
CisJIlxuc2V0IEZyZWVCU0QubG9hZGVyLmFjcGlfZGlzYWJsZWRfYnlfdXNlcj0xIgorICAgICBz
YWZlID0gIlxuc2V0IEZyZWVCU0QuaGludC5hcGljLjAuZGlzYWJsZWQ9MSIgLi4KKwkiXG5zZXQg
RnJlZUJTRC5ody5hdGEuYXRhX2RtYT0wIiAuLgorCSJcbnNldCBGcmVlQlNELmh3LmF0YS5hdGFw
aV9kbWE9MCIgLi4KKwkiXG5zZXQgRnJlZUJTRC5ody5hdGEud2M9MCIgLi4KKwkiXG5zZXQgRnJl
ZUJTRC5ody5laXNhX3Nsb3RzPTAiIC4uCisJIlxuc2V0IEZyZWVCU0QuaGludC5rYmRtdXguMC5k
aXNhYmxlZD0xIgorICAgICBncnViLmFkZF9tZW51IChoZWFkZXIgLi4gbm9ybWFsIC4uIGZvb3Rl
ciwgdGl0bGUpCisgICAgIGdydWIuYWRkX21lbnUgKGhlYWRlciAuLiAiIHNpbmdsZSIgLi4gbm9y
bWFsIC4uIGZvb3RlciwKKwkJICAgIHRpdGxlIC4uICIgKHNpbmdsZSkiKQorICAgICBncnViLmFk
ZF9tZW51IChoZWFkZXIgLi4gIiB2ZXJib3NlIiAuLiBub3JtYWwgLi4gZm9vdGVyLAorCQkgICAg
dGl0bGUgLi4gIiAodmVyYm9zZSkiKQorICAgICBncnViLmFkZF9tZW51IChoZWFkZXIgLi4gbm9h
Y3BpIC4uIGZvb3RlciwKKwkJICAgIHRpdGxlIC4uICIgKHdpdGhvdXQgQUNQSSkiKQorICAgICBn
cnViLmFkZF9tZW51IChoZWFkZXIgLi4gbm9hY3BpIC4uIHNhZmUgLi4gZm9vdGVyLAorCQkgICAg
dGl0bGUgLi4gIiAoc2FmZSBtb2RlKSIpCisgIGVuZAogCiAgIHJvb3QgPSAiKCIgLi4gZGV2aWNl
IC4uICIpLyIKICAgc291cmNlID0gInJvb3QgKCIgLi4gZGV2aWNlIC4uICIpXG5jaGFpbmxvYWRl
ciArMSIKQEAgLTU4LDExICs4MCwyNiBAQCBmdW5jdGlvbiBlbnVtX2RldmljZSAoZGV2aWNlLCBm
cywgdXVpZCkKICAgICB0aXRsZSA9ICJNUy1ET1MiCiAgIGVsc2VpZiAoZ3J1Yi5maWxlX2V4aXN0
IChyb290IC4uICJrZXJuZWwuc3lzIikpIHRoZW4KICAgICB0aXRsZSA9ICJGcmVlRE9TIgotICBl
bHNlaWYgKGdydWIuZmlsZV9leGlzdCAocm9vdCAuLiAiYm9vdC9sb2FkZXIiKSBhbmQKKyAgZWxz
ZWlmIChmcyA9PSAidWZzIiBhbmQgZ3J1Yi5maWxlX2V4aXN0IChyb290IC4uICJib290L2tlcm5l
bC9rZXJuZWwiKSBhbmQKIAkgIGdydWIuZmlsZV9leGlzdCAocm9vdCAuLiAiYm9vdC9kZXZpY2Uu
aGludHMiKSkgdGhlbgotICAgIHNvdXJjZSA9ICJyb290ICgiIC4uIGRldmljZSAuLiAiKVxuZnJl
ZWJzZCAvYm9vdC9sb2FkZXIiIC4uCi0gICAgICAiXG5mcmVlYnNkX2xvYWRlbnYgL2Jvb3QvZGV2
aWNlLmhpbnRzIgotICAgIHRpdGxlID0gIkZyZWVCU0QiCisgICAgIGhlYWRlciA9ICJzZXQgcm9v
dD0iIC4uIGRldmljZSAuLiAiXG5mcmVlYnNkIC9ib290L2tlcm5lbC9rZXJuZWwiCisgICAgIGZv
b3RlciA9ICJcbnNldCBGcmVlQlNELnZmcy5yb290Lm1vdW50ZnJvbT11ZnM6dWZzaWQvIiAuLiB1
dWlkIC4uCisJIlxuZnJlZWJzZF9sb2FkZW52IC9ib290L2RldmljZS5oaW50cyIKKyAgICAgdGl0
bGUgPSAiRnJlZUJTRCAob24gIiAuLiBmcyAuLiAiICIuLiBkZXZpY2UgLi4gIikiCisgICAgIGZy
ZWVic2RfdmFyaWFudHMgKHRpdGxlLCBoZWFkZXIsIGZvb3RlcikKKyAgICAgcmV0dXJuIDAKKyAg
ZWxzZWlmIChmcyA9PSAiemZzIiBhbmQgZ3J1Yi5maWxlX2V4aXN0IChyb290IC4uICJAL2Jvb3Qv
a2VybmVsL2tlcm5lbCIpIGFuZAorICAgICAgZ3J1Yi5maWxlX2V4aXN0IChyb290IC4uICJAL2Jv
b3QvZGV2aWNlLmhpbnRzIikpIHRoZW4KKyAgICAgaGVhZGVyID0gInNldCByb290PSIgLi4gZGV2
aWNlIC4uICJcbmZyZWVic2QgL0AvYm9vdC9rZXJuZWwva2VybmVsIgorICAgICBmb290ZXIgPSAg
IlxuZnJlZWJzZF9tb2R1bGVfZWxmIC9AL2Jvb3Qva2VybmVsL29wZW5zb2xhcmlzLmtvIiAuLgor
ICAgICAgIlxuZnJlZWJzZF9tb2R1bGVfZWxmIC9AL2Jvb3Qva2VybmVsL3pmcy5rbyIgLi4KKyAg
ICAgICJcbmZyZWVic2RfbW9kdWxlIC9AL2Jvb3QvemZzL3pwb29sLmNhY2hlIHR5cGU9L2Jvb3Qv
emZzL3pwb29sLmNhY2hlIiAuLgorICAgICAgIlxucHJvYmUgLWwgLXMgbmFtZSAkcm9vdCIgLi4K
KyAgICAgICJcbnNldCBGcmVlQlNELnZmcy5yb290Lm1vdW50ZnJvbT16ZnM6JG5hbWUiIC4uCisg
ICAgICAiXG5mcmVlYnNkX2xvYWRlbnYgL0AvYm9vdC9kZXZpY2UuaGludHMiCisgICAgIHRpdGxl
ID0gIkZyZWVCU0QgKG9uICIgLi4gZnMgLi4gIiAiLi4gZGV2aWNlIC4uICIpIgorICAgICBmcmVl
YnNkX3ZhcmlhbnRzICh0aXRsZSwgaGVhZGVyLCBmb290ZXIpCisgICAgIHJldHVybiAwCiAgIGVs
c2UKICAgICBncnViLmVudW1fZmlsZSAoZW51bV9maWxlLCByb290IC4uICJib290IikKICAgICBp
ZiBrZXJuZWxfbnVtIH49IDAgdGhlbgo=
--00504502daac852445046f3777e2--


