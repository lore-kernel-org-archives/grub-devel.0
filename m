Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dWIHz-0007AJ-7V
	for mharc-grub-devel@gnu.org; Sat, 15 Jul 2017 04:18:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58153)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.rakitnican@gmail.com>) id 1dWIHw-00079z-Ee
	for grub-devel@gnu.org; Sat, 15 Jul 2017 04:18:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.rakitnican@gmail.com>) id 1dWIHv-0007ux-LA
	for grub-devel@gnu.org; Sat, 15 Jul 2017 04:18:56 -0400
Received: from mail-ua0-x236.google.com ([2607:f8b0:400c:c08::236]:33079)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <samuel.rakitnican@gmail.com>)
	id 1dWIHv-0007uU-GK
	for grub-devel@gnu.org; Sat, 15 Jul 2017 04:18:55 -0400
Received: by mail-ua0-x236.google.com with SMTP id 46so434605uai.0
	for <grub-devel@gnu.org>; Sat, 15 Jul 2017 01:18:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=Z2pHteZqlcUjMlBLWq2KXFRcP+WJiVuBa52y5nW0tnw=;
	b=T6o1JevfHmvVXcOJJyCjSsdh+992aOLES3b7Ohfz2mRszJQtOSPTp/50GMSNHg4NCd
	qDMnpS06i+Ef9FoKkchxxCZkDyXrzzDTrjYNc/3eonAyPTSHIBTX7ppf+sKidDb57wEd
	Vm4Vpykp1bddmHMnXU7u4hz9yPxHDB1weYdV+bdim0BjsgchN6ufW+AEfeIq9VFgXkor
	KpIW34JJdnS0GEgbJzgLvVBR3Yw+mWVuP1maTcW+kK40SEOhUjZjBUlqsxEgv4YFB8+K
	ArVKsIJ+rMcs1prRm+e2o4pdL4RohJyyQREgqEpVKsYkkrpKtsuGlLYJ1hBotKinn/7z
	urrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=Z2pHteZqlcUjMlBLWq2KXFRcP+WJiVuBa52y5nW0tnw=;
	b=aZgyrSPKalya4npsuXcgtknpUNIDN7HUnjYc5uf9ABqLtCTrG42FgvO89pHt3i+TZP
	hKdGsCh8PBWQcrQEo2esW8sfCSsI8pHzQ24TS32pafxzeVVekjfawdt1+reS2o6xHU5M
	XmHG5RzrjMjL6j6kBZiZSGNtx4CLfOwohKjteegwb4vShdyCnExjIO9v3BQcSeEj8Id4
	iEagqlfC8TYNY6PSWk6KWksdzyAftMb+B60DW8ulEPbsYcomb3ixXVb6OdAPacbenrSo
	DYE/Z+1v71UsbPfPiCGSh4qMZA+aTNSgBJ6maePZTBjf0iFv8joJcKVEVUjBTsEHHBVP
	fDzA==
X-Gm-Message-State: AIVw112TYsTY77rP4eSfzbonSg0SjepxlLjije734Q+1VjSIPrLbri8S
	fGzfTo8KyBzoEPyiI7GrtTLyPZMIjcVf
X-Received: by 10.176.5.36 with SMTP id 33mr2988382uax.40.1500106733113; Sat,
	15 Jul 2017 01:18:53 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.103.108.6 with HTTP; Sat, 15 Jul 2017 01:18:52 -0700 (PDT)
From: =?UTF-8?Q?Samuel_Rakitni=C4=8Dan?= <samuel.rakitnican@gmail.com>
Date: Sat, 15 Jul 2017 10:18:52 +0200
Message-ID: <CAGDFdJBB8NeqCgBkShJAqww3hrXubcxBJVUVUmNEqL6tupLyCw@mail.gmail.com>
Subject: Messed up entries when 90fallback from linux-boot-prober is used
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="94eb2c124e50f3e751055456d0bd"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 Jul 2017 08:18:57 -0000

--94eb2c124e50f3e751055456d0bd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi!,

I have few Fedora installs where there is no grub installed, in this
case 30_os-prober probes the partition with the help of
linux-boot-prober.


Issue #1
The issue is that entries coming from linux-boot-prober are in random
order and grub2 just uses it as is. What happens is that newest kernel
does not make it in main menu as the kernels order are random.
Attached patch should fix that (it does for me).


Issue #2
In this same scenario, menu entries gets the same title for every
kernel entry that comes from ${LONGNAME}, since ${LLABEL} is not
present. It would be nice to implement kernel version somehow, but I
am not sure what would be the best approach that works for everything.

Output from linux-boot-prober:
/dev/sdb5:/dev/sdb5::/boot/vmlinuz-4.10.0-0.rc2.git2.1.fc26.x86_64:/boot/in=
itramfs-4.10.0-0.rc2.git2.1.fc26.x86_64.img:root=3D/dev/sdb5
/dev/sdb5:/dev/sdb5::/boot/vmlinuz-4.11.0-2.fc26.x86_64:/boot/initramfs-4.1=
1.0-2.fc26.x86_64.img:root=3D/dev/sdb5
/dev/sdb5:/dev/sdb5::/boot/vmlinuz-4.9.0-0.rc0.git7.1.fc26.x86_64:/boot/ini=
tramfs-4.9.0-0.rc0.git7.1.fc26.x86_64.img:root=3D/dev/sdb5

I was thinking of trimming the data coming from linux-boot-prober, in
particular ${LKERNEL} variable and implementing it with the menu entry
title, similarly like it is done for main system. Depending on variety
of distributions, this may be difficult to implement that works
consistently for all cases, not sure. But in the end it may be the
simplest to just add the whole content of ${LKERNEL} to the end of
title. Any thoughts?


Regards,

Samuel Rakitni=C4=8Dan

--94eb2c124e50f3e751055456d0bd
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="Fix-kernels-ordering-with-linux-boot-prober.patch"
Content-Disposition: attachment; 
	filename="Fix-kernels-ordering-with-linux-boot-prober.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_j550kheh0

LS0tIC90bXAvMzBfb3MtcHJvYmVyLmluCTIwMTctMDctMTUgMDk6MzA6MjkuNjY4MjM2Mzg1ICsw
MjAwCisrKyAvdG1wLzMwX29zLXByb2Jlci5pbi5uZXcJMjAxNy0wNy0xNSAwOTozNjo1My4zNzIy
NzM0OTkgKzAyMDAKQEAgLTE5NCw3ICsxOTQsNyBAQAogICAgICAgaWYgWyAieCRCVFJGUyIgPSAi
eGJ0cmZzIiBdOyB0aGVuCiAgICAgICAgICBMSU5VWFBST0JFRD0iYGxpbnV4LWJvb3QtcHJvYmVy
IGJ0cmZzICR7QlRSRlN1dWlkfSAke0JUUkZTc3Vidm9sfSAgMj4gL2Rldi9udWxsIHwgdHIgJyAn
ICdeJyB8IHBhc3RlIC1zIC1kICcgJ2AiCiAgICAgICBlbHNlCi0gICAgICAgICBMSU5VWFBST0JF
RD0iYGxpbnV4LWJvb3QtcHJvYmVyICR7REVWSUNFfSAyPiAvZGV2L251bGwgfCB0ciAnICcgJ14n
IHwgcGFzdGUgLXMgLWQgJyAnYCIKKyAgICAgICAgIExJTlVYUFJPQkVEPSJgbGludXgtYm9vdC1w
cm9iZXIgJHtERVZJQ0V9IDI+IC9kZXYvbnVsbCB8IHNvcnQgLXJWIC10OiAtazQgfCB0ciAnICcg
J14nIHwgcGFzdGUgLXMgLWQgJyAnYCIKICAgICAgIGZpCiAgICAgICBwcmVwYXJlX2Jvb3RfY2Fj
aGU9CiAgICAgICBib290X2RldmljZV9pZD0K
--94eb2c124e50f3e751055456d0bd--

