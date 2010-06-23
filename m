Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ORVBZ-0003RL-Fw
	for mharc-grub-devel@gnu.org; Wed, 23 Jun 2010 15:00:33 -0400
Received: from [140.186.70.92] (port=55292 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ORVBW-0003Om-FE
	for grub-devel@gnu.org; Wed, 23 Jun 2010 15:00:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <groknok@gmail.com>) id 1ORVBU-0005nX-V1
	for grub-devel@gnu.org; Wed, 23 Jun 2010 15:00:30 -0400
Received: from mail-ww0-f41.google.com ([74.125.82.41]:38122)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <groknok@gmail.com>) id 1ORVBU-0005nN-Jn
	for grub-devel@gnu.org; Wed, 23 Jun 2010 15:00:28 -0400
Received: by wwb31 with SMTP id 31so993006wwb.0
	for <grub-devel@gnu.org>; Wed, 23 Jun 2010 12:00:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=YFrvk8kr6Hhk0hQSVcfSs0c0OaQrkbD1/WMhw8Dlw6U=;
	b=GDxlrIUOxekEaMSTbOH8fWEX/s1N+Te+x7xntDg9Txm/ph640/LyD7//XqhXbvoEoL
	Tu20pEFQG6BqswLnq3YB5LdFtUCF0C3ymvigCVG9Pusi13mVCv4X0b9Hz0NFGJdRoDso
	Rl6af46+u5f0Gq0JKcGgDxhBogolr87aMdjvo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=PaOF9s/sw9z87Ex1EzNyS9bdmrIcq+AJFrE3sOAi10j6EW9ZbH0dRq2MkM+u4t9kYE
	oiBZ/jproCC4kIVTee2JtfvqiHK+RtDQx1qpbWEK5zrshrmRRWHefcQ2n3NUfTgFR75o
	f0Fj7PC5yBKDVEJ8mCgUAbmvCHs/a57jQAC78=
MIME-Version: 1.0
Received: by 10.216.87.130 with SMTP id y2mr6425918wee.13.1277319627430; Wed, 
	23 Jun 2010 12:00:27 -0700 (PDT)
Received: by 10.216.163.193 with HTTP; Wed, 23 Jun 2010 12:00:27 -0700 (PDT)
In-Reply-To: <841040.37429.qm@web24906.mail.ird.yahoo.com>
References: <841040.37429.qm@web24906.mail.ird.yahoo.com>
Date: Wed, 23 Jun 2010 20:00:27 +0100
Message-ID: <AANLkTinWUiNSbqv8RPr9cAHLxLf5nkz4Ctm-0C0YcMfI@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=0016e6da2eb6a85bca0489b7269f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support Fedora 13 initrd filenames
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 23 Jun 2010 19:00:31 -0000

--0016e6da2eb6a85bca0489b7269f
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

> ----- Forwarded Message ----
> From: Pavel Roskin <proski@gnu.org>
> To: grub-devel@gnu.org
> Sent: Sat, 19 June, 2010 2:38:26
> Subject: [PATCH] Support Fedora 13 initrd filenames
>
> Hello!
>
> The initial ramdisk on Fedora 13 is called "initramfs-${version}.img" unl=
ike older versions of Fedora, which used "initrd-${version}.img"
>
> The patch has been tested on Fedora 13.
>
> ChangeLog:
>
> =A0 =A0 =A0 =A0* util/grub.d/10_linux.in: Add support for initrd images o=
n Fedora 13.
>
> --- util/grub.d/10_linux.in =A0 =A02010-06-09 18:43:25 +0000
> +++ util/grub.d/10_linux.in =A0 =A02010-06-18 21:09:00 +0000
> @@ -114,8 +114,9 @@
>
> =A0 initrd=3D
> =A0 for i in "initrd.img-${version}" "initrd-${version}.img" \
> - =A0 =A0 =A0 "initrd-${version}" "initrd.img-${alt_version}" \
> - =A0 =A0 =A0 "initrd-${alt_version}.img" "initrd-${alt_version}"; do
> + =A0 =A0 =A0 "initrd-${version}" "initramfs-${version}.img" \
> + =A0 =A0 =A0 "initrd.img-${alt_version}" "initrd-${alt_version}.img" \
> + =A0 =A0 =A0 "initrd-${alt_version}" "initramfs-${alt_version}.img"; do
> =A0 =A0 if test -e "${dirname}/${i}" ; then
> =A0 =A0 =A0 initrd=3D"$i"
> =A0 =A0 =A0 break
>
>
>
> --Regards,
> Pavel Roskin

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

I applied the change detailed above on my PC running grub 1.98 and it
worked well.

It would be good also to boot Fedora partitions that lack Grub. In
order to do that (with initrd) I have modified 90fallback, a file from
os-prober v. 1.38. I am attaching the original file and a patch file.
My changes were few: I added one line, changed another and added one
comment line.

The modified 90fallback works well on my PC with Fedora 13, and I
expect it will work well with recent Fedora versions.

I am not sure where upstream for os-prober is. I downloaded 1.38 from
Debian Sid. So if this is not the right mailing list to propose
changes to os-prober, please let me know where I should go.

Note that there have been other requests for changes to this same
file. For example, see this:
https://bugs.launchpad.net/ubuntu/+source/os-prober/+bug/420900

--0016e6da2eb6a85bca0489b7269f
Content-Type: application/octet-stream; name="90fallback.orig"
Content-Disposition: attachment; filename="90fallback.orig"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gasihrut0

IyEvYmluL3NoCiMgRmFsbGJhY2sgaW4gY2FzZSBub3RoaW5nIGVsc2Ugd29ya3MuIExvb2sgZm9y
IHZtbGludVt4el0gZmlsZSBpbiByb290IGFuZAojIC9ib290LCBzZWUgaWYgdGhlcmUgaXMgYSBt
YXRjaGluZyBpbml0cmQsIGFuZCB3aW5nIGl0LgouIC91c3Ivc2hhcmUvb3MtcHJvYmVyL2NvbW1v
bi5zaApzZXQgLWUKCnBhcnRpdGlvbj0iJDEiCmJvb3RwYXJ0PSIkMiIKbXBvaW50PSIkMyIKdHlw
ZT0iJDQiCgptYXBwZWRwYXJ0aXRpb249JChtYXBkZXZmcyAiJHBhcnRpdGlvbiIgMj4vZGV2L251
bGwpIHx8IG1hcHBlZHBhcnRpdGlvbj0iJHBhcnRpdGlvbiIKCmV4aXRjb2RlPTEKZm9yIGtlcm5w
YXQgaW4gL3ZtbGludXogL3ZtbGludXggL2Jvb3Qvdm1saW51eiAvYm9vdC92bWxpbnV4ICIvYm9v
dC92bWxpbnV6KiIgXAoJICAgICAgICAiL2Jvb3Qvdm1saW51eCoiICIvdm1saW51eioiICIvdm1s
aW51eCoiOyBkbwoJaWYgZWNobyAiJGtlcm5wYXQiIHwgZ3JlcCAtcSBib290LzsgdGhlbgoJCWtl
cm5ib290cGFydD0iJGJvb3RwYXJ0IgoJZWxzZQoJCWtlcm5ib290cGFydD0iJHBhcnRpdGlvbiIK
CWZpCglmb3Iga2VybmZpbGUgaW4gJChldmFsIGxzICIkbXBvaW50JGtlcm5wYXQiIDI+L2Rldi9u
dWxsKTsgZG8KCQlrZXJuYmFzZWZpbGU9JChlY2hvICIka2VybmZpbGUiIHwgc2VkICJzIV4kbXBv
aW50ISEiKQoJCWlmIFsgLWYgIiRrZXJuZmlsZSIgXSAmJiBbICEgLUwgIiRrZXJuZmlsZSIgXTsg
dGhlbgoJCQlpbml0cmRuYW1lPSQoZWNobyAiJGtlcm5maWxlIiB8IHNlZCAicy92bWxpbnVbenhd
L2luaXRyZFwqLyIpCgkJCSMgQXJjaCBMaW51eCBuYW1lcyBpdHMgaW5pdHJkcyB3ZWlyZGx5LiAg
V2UgdGFrZQoJCQkjIHNvbWUgY2FyZSBoZXJlIHRvIGF2b2lkIGZhbHNlIHBvc2l0aXZlcyBvbiBv
dGhlcgoJCQkjIHN5c3RlbXMsIHNpbmNlIGtlcm5lbC5pbWcgY291bGQgY29uY2VpdmFibHkgYmUg
YQoJCQkjIGtlcm5lbCBpdHNlbGYuCgkJCWluaXRyZG5hbWUyPSQoZWNobyAiJGtlcm5maWxlIiB8
IHNlZCAtbiAncy92bWxpbnVbenhdXChbMC05XVswLTldKlwpL2tlcm5lbFwxL3AnIHwgc2VkICdz
LyQvLmltZy8nKQoJCQlmb3VuZGluaXRyZD0wCgkJCWZvciBpbml0cmQgaW4gJChldmFsIGxzICIk
aW5pdHJkbmFtZSIgIiRpbml0cmRuYW1lMiIgMj4vZGV2L251bGwpOyBkbwoJCQkJaWYgWyAtZiAi
JGluaXRyZCIgXSAmJiBbICEgLUwgIiRpbml0cmQiIF07IHRoZW4KCQkJCQlpbml0cmQ9JChlY2hv
ICIkaW5pdHJkIiB8IHNlZCAicyFeJG1wb2ludCEhIikKCQkJCQlyZXN1bHQgIiRwYXJ0aXRpb246
JGtlcm5ib290cGFydDo6JGtlcm5iYXNlZmlsZTokaW5pdHJkOnJvb3Q9JG1hcHBlZHBhcnRpdGlv
biIKCQkJCQlleGl0Y29kZT0wCgkJCQkJZm91bmRpbml0cmQ9MQoJCQkJZmkKCQkJZG9uZQoJCQlp
ZiBbICIkZm91bmRpbml0cmQiID0gMCBdOyB0aGVuCgkJCQlyZXN1bHQgIiRwYXJ0aXRpb246JGtl
cm5ib290cGFydDo6JGtlcm5iYXNlZmlsZTo6cm9vdD0kbWFwcGVkcGFydGl0aW9uIgoJCQkJZXhp
dGNvZGU9MAoJCQlmaQoJCWZpCglkb25lCmRvbmUKZXhpdCAiJGV4aXRjb2RlIgo=
--0016e6da2eb6a85bca0489b7269f
Content-Type: text/x-patch; charset=US-ASCII; name="90fallback.patch"
Content-Disposition: attachment; filename="90fallback.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gasiizfs1

LS0tIDkwZmFsbGJhY2sub3JpZwkyMDEwLTA2LTIyIDIzOjQ3OjM4Ljg3MzM3OTMzOSArMDEwMAor
KysgOTBmYWxsYmFjawkyMDEwLTA2LTIyIDIzOjU0OjQzLjUyNTc0NTU2MCArMDEwMApAQCAtMjgs
OCArMjgsMTAgQEAKIAkJCSMgc3lzdGVtcywgc2luY2Uga2VybmVsLmltZyBjb3VsZCBjb25jZWl2
YWJseSBiZSBhCiAJCQkjIGtlcm5lbCBpdHNlbGYuCiAJCQlpbml0cmRuYW1lMj0kKGVjaG8gIiRr
ZXJuZmlsZSIgfCBzZWQgLW4gJ3Mvdm1saW51W3p4XVwoWzAtOV1bMC05XSpcKS9rZXJuZWxcMS9w
JyB8IHNlZCAncy8kLy5pbWcvJykKKwkJCSMgSGFuZGxlIEZlZG9yYSBwYXJ0aXRpb25zIHdpdGhv
dXQgR3J1YgorCQkJaW5pdHJkbmFtZTM9JChlY2hvICIka2VybmZpbGUiIHwgc2VkICJzL3ZtbGlu
dVt6eF0vaW5pdHJhbWZzXCovIiB8IHNlZCAncy8kLy5pbWcvJykKIAkJCWZvdW5kaW5pdHJkPTAK
LQkJCWZvciBpbml0cmQgaW4gJChldmFsIGxzICIkaW5pdHJkbmFtZSIgIiRpbml0cmRuYW1lMiIg
Mj4vZGV2L251bGwpOyBkbworCQkJZm9yIGluaXRyZCBpbiAkKGV2YWwgbHMgIiRpbml0cmRuYW1l
IiAiJGluaXRyZG5hbWUyIiAiJGluaXRyZG5hbWUzIiAyPi9kZXYvbnVsbCk7IGRvCiAJCQkJaWYg
WyAtZiAiJGluaXRyZCIgXSAmJiBbICEgLUwgIiRpbml0cmQiIF07IHRoZW4KIAkJCQkJaW5pdHJk
PSQoZWNobyAiJGluaXRyZCIgfCBzZWQgInMhXiRtcG9pbnQhISIpCiAJCQkJCXJlc3VsdCAiJHBh
cnRpdGlvbjoka2VybmJvb3RwYXJ0Ojoka2VybmJhc2VmaWxlOiRpbml0cmQ6cm9vdD0kbWFwcGVk
cGFydGl0aW9uIgo=
--0016e6da2eb6a85bca0489b7269f--

