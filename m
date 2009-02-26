Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LcjQ9-0006Ei-7e
	for mharc-grub-devel@gnu.org; Thu, 26 Feb 2009 11:49:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LcjQ7-0006EG-LT
	for grub-devel@gnu.org; Thu, 26 Feb 2009 11:49:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LcjQ5-0006DG-Ft
	for grub-devel@gnu.org; Thu, 26 Feb 2009 11:49:10 -0500
Received: from [199.232.76.173] (port=33811 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LcjQ5-0006D6-7M
	for grub-devel@gnu.org; Thu, 26 Feb 2009 11:49:09 -0500
Received: from mail-ew0-f179.google.com ([209.85.219.179]:48905)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bique.alexandre@gmail.com>) id 1LcjQ4-0008I3-Lh
	for grub-devel@gnu.org; Thu, 26 Feb 2009 11:49:08 -0500
Received: by ewy27 with SMTP id 27so720307ewy.42
	for <grub-devel@gnu.org>; Thu, 26 Feb 2009 08:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=4vrdkAjQLgQZ9iGnL5z8VN1oay75jtrVSgt9nZ9AroI=;
	b=OKV+ryyyD1xn6QFuHXOZSdYOY3/lx6dIhWMqu8nyxNrpsmGSOs+J0tYKq7D+h7U8Ht
	INYzc4gAjD2jfIxKB23ZMSW3bA8DcS2EwoDdOurZJrmSVDhSeMML8Oz1HeJ47yzSGEQ3
	rHh1pU9V79/CrgaPJcLR8VGyoLw3H1qLCi/AA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=cTOBb7WYEMjj5mh/78OzEiamTtOdXQeyRlqR0Owh4U2GW56+t4c3tF3YQeIpPztKdI
	ITUG7T3xmPB+cmoGePt8kSkxjmI7ltLINPoHTa8h2n+9bu1MqUk1fR1nALA/7BUYUVaB
	+gxnlYIm30AUgMPyZTAPzDLCfYdadx+AqyONQ=
MIME-Version: 1.0
Received: by 10.142.84.5 with SMTP id h5mr755019wfb.81.1235666946709; Thu, 26 
	Feb 2009 08:49:06 -0800 (PST)
In-Reply-To: <5d3bb3090902260840y49d4a519hf8012d992306176@mail.gmail.com>
References: <5d3bb3090902260840y49d4a519hf8012d992306176@mail.gmail.com>
Date: Thu, 26 Feb 2009 16:49:06 +0000
Message-ID: <5d3bb3090902260849k6e0e7550n918b07b144aaf7c5@mail.gmail.com>
From: Alexandre Bique <bique.alexandre@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636e910ef6b5ab70463d521d3
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] make install on windows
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
X-List-Received-Date: Thu, 26 Feb 2009 16:49:11 -0000

--001636e910ef6b5ab70463d521d3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Thu, Feb 26, 2009 at 4:40 PM, Alexandre Bique
<bique.alexandre@gmail.com> wrote:
> Hi,
>
> On windows with cygwin or mingw, when i do make install, it installs
> linux elf32 files instead of windows *.exe.
>
> Here is a patch to install the right file depending on $(EXEEXT).
>
> Thank you.

Ooouuuppss, there is a little mistake : $(EXEXT) instead of $(EXEEXT).
Take the new patch.

Sorry.

-- 
Alexandre Bique

--001636e910ef6b5ab70463d521d3
Content-Type: application/octet-stream; 
	name="grub2-r2001-make-install-win32-2.patch"
Content-Disposition: attachment; 
	filename="grub2-r2001-make-install-win32-2.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_frno58o71

SW5kZXg6IE1ha2VmaWxlLmluDQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09DQotLS0gTWFrZWZpbGUuaW4JKHJldmlzaW9u
IDIwMDEpDQorKysgTWFrZWZpbGUuaW4JKHdvcmtpbmcgY29weSkNCkBAIC0yMjIsMTQgKzIyMiwx
NCBAQA0KIAkgICQoSU5TVEFMTF9EQVRBKSAkJGRpciQkZmlsZSAkKERFU1RESVIpJChwa2dkYXRh
ZGlyKS8kJGRlc3Q7IFwKIAlkb25lCiAJJChta2luc3RhbGxkaXJzKSAkKERFU1RESVIpJChiaW5k
aXIpICQoREVTVERJUikkKG1hbmRpcikvbWFuMQotCUBsaXN0PSckKGJpbl9VVElMSVRJRVMpJzsg
Zm9yIGZpbGUgaW4gJCRsaXN0OyBkbyBcCisJQGxpc3Q9JyQoYmluX1VUSUxJVElFUzo9JChFWEVF
WFQpKSc7IGZvciBmaWxlIGluICQkbGlzdDsgZG8gXAogCSAgaWYgdGVzdCAtZiAiJCRmaWxlIjsg
dGhlbiBkaXI9OyBlbHNlIGRpcj0iJChzcmNkaXIpLyI7IGZpOyBcCiAJICBkZXN0PSJgZWNobyAk
JGZpbGUgfCBzZWQgJ3MsLiovLCwnIHwgc2VkICckKHRyYW5zZm9ybSknYCI7IFwKIAkgICQoSU5T
VEFMTF9QUk9HUkFNKSAkJGRpciQkZmlsZSAkKERFU1RESVIpJChiaW5kaXIpLyQkZGVzdDsgXAog
CSAgJChIRUxQMk1BTikgLS1zZWN0aW9uPTEgJChidWlsZGRpcikvJCRmaWxlID4gJChERVNURElS
KSQobWFuZGlyKS9tYW4xLyQkZGVzdC4xOyBcCiAJZG9uZQogCSQobWtpbnN0YWxsZGlycykgJChE
RVNURElSKSQoc2JpbmRpcikgJChERVNURElSKSQobWFuZGlyKS9tYW44Ci0JQGxpc3Q9JyQoc2Jp
bl9VVElMSVRJRVMpJzsgZm9yIGZpbGUgaW4gJCRsaXN0OyBkbyBcCisJQGxpc3Q9JyQoc2Jpbl9V
VElMSVRJRVM6PSQoRVhFRVhUKSknOyBmb3IgZmlsZSBpbiAkJGxpc3Q7IGRvIFwKIAkgIGlmIHRl
c3QgLWYgIiQkZmlsZSI7IHRoZW4gZGlyPTsgZWxzZSBkaXI9IiQoc3JjZGlyKS8iOyBmaTsgXAog
CSAgZGVzdD0iYGVjaG8gJCRmaWxlIHwgc2VkICdzLC4qLywsJyB8IHNlZCAnJCh0cmFuc2Zvcm0p
J2AiOyBcCiAJICAkKElOU1RBTExfUFJPR1JBTSkgJCRkaXIkJGZpbGUgJChERVNURElSKSQoc2Jp
bmRpcikvJCRkZXN0OyBcCg==
--001636e910ef6b5ab70463d521d3--


