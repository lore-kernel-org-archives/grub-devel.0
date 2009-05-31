Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAh7C-0006XQ-Mp
	for mharc-grub-devel@gnu.org; Sun, 31 May 2009 05:14:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAh75-0006VY-L2
	for grub-devel@gnu.org; Sun, 31 May 2009 05:13:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAh6z-0006U3-R8
	for grub-devel@gnu.org; Sun, 31 May 2009 05:13:54 -0400
Received: from [199.232.76.173] (port=56513 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAh6y-0006TZ-An
	for grub-devel@gnu.org; Sun, 31 May 2009 05:13:48 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:46899)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAh6x-0003Bs-KI
	for grub-devel@gnu.org; Sun, 31 May 2009 05:13:47 -0400
Received: by bwz5 with SMTP id 5so7638730bwz.42
	for <grub-devel@gnu.org>; Sun, 31 May 2009 02:13:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=lV3xTTkHx8OzHqhOLObo9cloEzPJclhPplsDcsmUcjU=;
	b=dtI/yhIZeamfEU7GkNngb3g0tqtfW+Z/QoZL2FcSFvr63fCt1tFLFI/ptwr2jcTv5Z
	o1nZPcFqh6YCpNnO71uN9nM/JWuhH/KB3SmN1wMxY/7GhQWqYlY+LvK/eSy4E4Hv1MEp
	8XU9wXGxg1CsYWXZI3fuwMpDnqwKC1jnvZfB0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=gpyy6V32+Vzp4Ktou3S5rUT1TFDSudVrpAM7AQz+hgApGtqMNZizQl05CNAPMUDfKm
	9grpwiaS4L69UU0JOLH5NSWyV9HP6IfOr060IN7AiA3WSPp82sM7M2nSYQ+of6gcxIiR
	pByHzh2/83vOrykPnqoZxCEEYFBwX5d3I2lR8=
MIME-Version: 1.0
Received: by 10.204.64.136 with SMTP id e8mr4386931bki.46.1243761226629; Sun, 
	31 May 2009 02:13:46 -0700 (PDT)
In-Reply-To: <d7ead6de0905300739q3d6f9c20r7befb60c79712f70@mail.gmail.com>
References: <d7ead6de0905300739q3d6f9c20r7befb60c79712f70@mail.gmail.com>
Date: Sun, 31 May 2009 11:13:46 +0200
Message-ID: <d7ead6de0905310213q4de1d66ana5eed60365d29a24@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5aa7c194296046b31baab
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 1/18] Use more standard .asciz instead of .string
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
X-List-Received-Date: Sun, 31 May 2009 09:13:56 -0000

--001636c5aa7c194296046b31baab
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sat, May 30, 2009 at 4:39 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Hello. Here begins series of patches to make grub2 compile with
> apple's toolchain. It's actually just a split of previous patch. As
> there were no opposition to previous patch I will commit this series
> soon if nobody opposes
>
Patch was reversed
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5aa7c194296046b31baab
Content-Type: text/x-patch; charset=US-ASCII; name="01_asciz.diff"
Content-Disposition: attachment; filename="01_asciz.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvdjb6581

ZGlmZiAtLWdpdCBhL2Jvb3QvaTM4Ni9wYy9ib290LlMgYi9ib290L2kzODYvcGMvYm9vdC5TCmlu
ZGV4IDgwNTY3MzEuLjljY2ZiY2EgMTAwNjQ0Ci0tLSBhL2Jvb3QvaTM4Ni9wYy9ib290LlMKKysr
IGIvYm9vdC9pMzg2L3BjL2Jvb3QuUwpAQCAtMzkwLDExICszOTAsMTEgQEAgZ2VuZXJhbF9lcnJv
cjoKICAgICAgICAgaW50CSQweDE4CiBzdG9wOglqbXAJc3RvcAogCi1ub3RpZmljYXRpb25fc3Ry
aW5nOgkuc3RyaW5nICJHUlVCICIKLWdlb21ldHJ5X2Vycm9yX3N0cmluZzoJLnN0cmluZyAiR2Vv
bSIKLWhkX3Byb2JlX2Vycm9yX3N0cmluZzoJLnN0cmluZyAiSGFyZCBEaXNrIgotcmVhZF9lcnJv
cl9zdHJpbmc6CS5zdHJpbmcgIlJlYWQiCi1nZW5lcmFsX2Vycm9yX3N0cmluZzoJLnN0cmluZyAi
IEVycm9yIgorbm90aWZpY2F0aW9uX3N0cmluZzoJLmFzY2l6ICJHUlVCICIKK2dlb21ldHJ5X2Vy
cm9yX3N0cmluZzoJLmFzY2l6ICJHZW9tIgoraGRfcHJvYmVfZXJyb3Jfc3RyaW5nOgkuYXNjaXog
IkhhcmQgRGlzayIKK3JlYWRfZXJyb3Jfc3RyaW5nOgkuYXNjaXogIlJlYWQiCitnZW5lcmFsX2Vy
cm9yX3N0cmluZzoJLmFzY2l6ICIgRXJyb3IiCiAKIC8qCiAgKiBtZXNzYWdlOiB3cml0ZSB0aGUg
c3RyaW5nIHBvaW50ZWQgdG8gYnkgJXNpCkBAIC00NjQsNyArNDY0LDggQEAgcHJvYmVfbG9vcDoK
IAlNU0coZmRfcHJvYmVfZXJyb3Jfc3RyaW5nKQogCWptcAlnZW5lcmFsX2Vycm9yCiAKLWZkX3By
b2JlX2Vycm9yX3N0cmluZzoJLnN0cmluZyAiRmxvcHB5IgorLyogIkZsb3BweSIgKi8KK2ZkX3By
b2JlX2Vycm9yX3N0cmluZzoJLmFzY2l6ICJGbG9wcHkiCiAKIDE6CiAJLyogcGVyZm9ybSByZWFk
ICovCmRpZmYgLS1naXQgYS9ib290L2kzODYvcGMvZGlza2Jvb3QuUyBiL2Jvb3QvaTM4Ni9wYy9k
aXNrYm9vdC5TCmluZGV4IDk1Zjg3YTAuLjBjOGU3NWQgMTAwNjQ0Ci0tLSBhL2Jvb3QvaTM4Ni9w
Yy9kaXNrYm9vdC5TCisrKyBiL2Jvb3QvaTM4Ni9wYy9kaXNrYm9vdC5TCkBAIC0zMjYsMTQgKzMy
NiwxNCBAQCBnZW5lcmFsX2Vycm9yOgogLyogZ28gaGVyZSB3aGVuIHlvdSBuZWVkIHRvIHN0b3Ag
dGhlIG1hY2hpbmUgaGFyZCBhZnRlciBhbiBlcnJvciBjb25kaXRpb24gKi8KIHN0b3A6CWptcAlz
dG9wCiAKLW5vdGlmaWNhdGlvbl9zdHJpbmc6CS5zdHJpbmcgImxvYWRpbmciCitub3RpZmljYXRp
b25fc3RyaW5nOgkuYXNjaXogImxvYWRpbmciCiAKLW5vdGlmaWNhdGlvbl9zdGVwOgkuc3RyaW5n
ICIuIgotbm90aWZpY2F0aW9uX2RvbmU6CS5zdHJpbmcgIlxyXG4iCitub3RpZmljYXRpb25fc3Rl
cDoJLmFzY2l6ICIuIgorbm90aWZpY2F0aW9uX2RvbmU6CS5hc2NpeiAiXHJcbiIKIAkKLWdlb21l
dHJ5X2Vycm9yX3N0cmluZzoJLnN0cmluZyAiR2VvbSIKLXJlYWRfZXJyb3Jfc3RyaW5nOgkuc3Ry
aW5nICJSZWFkIgotZ2VuZXJhbF9lcnJvcl9zdHJpbmc6CS5zdHJpbmcgIiBFcnJvciIKK2dlb21l
dHJ5X2Vycm9yX3N0cmluZzoJLmFzY2l6ICJHZW9tIgorcmVhZF9lcnJvcl9zdHJpbmc6CS5hc2Np
eiAiUmVhZCIKK2dlbmVyYWxfZXJyb3Jfc3RyaW5nOgkuYXNjaXogIiBFcnJvciIKIAogLyoKICAq
IG1lc3NhZ2U6IHdyaXRlIHRoZSBzdHJpbmcgcG9pbnRlZCB0byBieSAlc2kKZGlmZiAtLWdpdCBh
L2luY2x1ZGUvZ3J1Yi9kbC5oIGIvaW5jbHVkZS9ncnViL2RsLmgKaW5kZXggNGZmNjI0MC4uNTVm
NWQ0ZSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2RsLmgKKysrIGIvaW5jbHVkZS9ncnViL2Rs
LmgKQEAgLTQxLDEwICs0MSwxMCBAQCBzdGF0aWMgdm9pZCBcCiBncnViX21vZF9maW5pICh2b2lk
KQogCiAjZGVmaW5lIEdSVUJfTU9EX05BTUUobmFtZSkJXAotX19hc21fXyAoIi5zZWN0aW9uIC5t
b2RuYW1lXG4uc3RyaW5nIFwiIiAjbmFtZSAiXCJcbiIpCitfX2FzbV9fICgiLnNlY3Rpb24gLm1v
ZG5hbWVcbi5hc2NpeiBcIiIgI25hbWUgIlwiXG4iKQogCiAjZGVmaW5lIEdSVUJfTU9EX0RFUChu
YW1lKQlcCi1fX2FzbV9fICgiLnNlY3Rpb24gLm1vZGRlcHNcbi5zdHJpbmcgXCIiICNuYW1lICJc
IlxuIikKK19fYXNtX18gKCIuc2VjdGlvbiAubW9kZGVwc1xuLmFzY2l6IFwiIiAjbmFtZSAiXCJc
biIpCiAKIHN0cnVjdCBncnViX2RsX3NlZ21lbnQKIHsK
--001636c5aa7c194296046b31baab--


