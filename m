Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxLeK-0006Mr-Ug
	for mharc-grub-devel@gnu.org; Sun, 29 Dec 2013 14:03:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43936)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VxLeE-0006MW-3X
	for grub-devel@gnu.org; Sun, 29 Dec 2013 14:03:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VxLe9-00043j-G7
	for grub-devel@gnu.org; Sun, 29 Dec 2013 14:03:38 -0500
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:53185)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VxLe9-00043f-7s
	for grub-devel@gnu.org; Sun, 29 Dec 2013 14:03:33 -0500
Received: by mail-lb0-f169.google.com with SMTP id u14so5262301lbd.0
	for <grub-devel@gnu.org>; Sun, 29 Dec 2013 11:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:date:in-reply-to:references:content-type
	:mime-version:content-transfer-encoding;
	bh=qyKaed3RZhISiHWlsHL7dlPmcvTZeCIfwEfW1ue4Bb8=;
	b=hfhYoj3JWSR/oeRWG1FCBMyKRX7uNU7djddxD0QauHflF7RbamUgeKwTMRcNdtl3fh
	3Z579bJWL3vO6VYjfn+QQIN7x8SZSRQzMyJyC5742gXZQOzTPDqYBB/JvRpC5yGCQbvG
	dFH9KBcPpzZcXN/O5UuE7nicrttiLdz3w7N396FEjslXjSi4wRsMlIejAFSoMDtqzoEL
	4bGBtL7wxKI83XZ8Ta9+93jVMn7iShdMna1FI0E7cLwepzZ7IFdFlbePXzwNOv0rZed2
	r+4pe/DGaFoSLijw8Nh9bAP98nNSXSDmqMRIlgypeLjbVlviQ72BJI+Lpavjsew37l71
	Wmsw==
X-Received: by 10.152.219.166 with SMTP id pp6mr10484457lac.46.1388343811977; 
	Sun, 29 Dec 2013 11:03:31 -0800 (PST)
Received: from [192.168.1.44] (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id h11sm26122126lbg.8.2013.12.29.11.03.31
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 29 Dec 2013 11:03:31 -0800 (PST)
Message-ID: <1388343810.918.120.camel@opensuse.site>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Date: Sun, 29 Dec 2013 23:03:30 +0400
In-Reply-To: <CAF7UmSwS9ZnSGYXxcnTBg_EADGAhuY5zw7gS04xPVJCeXTbWWQ@mail.gmail.com>
References: <1388171255.918.80.camel@opensuse.site> <52BF0657.806@gmail.com>
	<1388252883.918.88.camel@opensuse.site>
	<1388257239.918.92.camel@opensuse.site>
	<CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
	<1388294644.918.99.camel@opensuse.site>
	<CAF7UmSwUcPmAfjzunGQyt6gVkoM7yfVR5Vi3QVF_EfKTu_4i1g@mail.gmail.com>
	<CAF7UmSzi37e70uEt1c2b1Cnn9dO_MMcVaUNbjT7sgg-ZOhsyeA@mail.gmail.com>
	<CAF7UmSzB_Xz6KVQDf8+y3hExJjKmkW8VGu3ej0iqRUEsH76TZQ@mail.gmail.com>
	<1388325687.918.107.camel@opensuse.site>
	<CAF7UmSwS9ZnSGYXxcnTBg_EADGAhuY5zw7gS04xPVJCeXTbWWQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.10.2 
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Dec 2013 19:03:42 -0000

В Вс, 29/12/2013 в 18:12 +0000, Leif Lindholm пишет:
> On 29 December 2013 14:01, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
> >> On arm64_efi stripflags obviously.
> >
> > Yes, this works (i.e. - grub-mkimage does not fail). Of course, module
> > relocation happens at run time and I do not have hardware or software to
> > test it - could you do it? You can download RPM here:
> >
> > https://api.opensuse.org/build/home:arvidjaar:grub2-next:ARM/openSUSE_Factory/aarch64/grub2/grub2-arm64-efi-2.02~beta2-225.1.aarch64.rpm
> 
> Unfortunately, this link appears to require authentication.
> 

Sorry.

https://dl.dropboxusercontent.com/u/25585681/grub2-arm64-efi-2.02~beta2-225.1.aarch64.rpm
https://dl.dropboxusercontent.com/u/25585681/grub2-2.02~beta2-225.1.aarch64.rpm



