Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RQprL-00032z-88
	for mharc-grub-devel@gnu.org; Wed, 16 Nov 2011 19:29:43 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57123)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RQprI-00032G-Rb
	for grub-devel@gnu.org; Wed, 16 Nov 2011 19:29:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RQprH-0005Nj-4Z
	for grub-devel@gnu.org; Wed, 16 Nov 2011 19:29:40 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:44913)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RQprH-0005NX-09
	for grub-devel@gnu.org; Wed, 16 Nov 2011 19:29:39 -0500
Received: by faas10 with SMTP id s10so2771683faa.0
	for <grub-devel@gnu.org>; Wed, 16 Nov 2011 16:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=RgcV2dyzZzjchEp2mOHZGU3a8QklJ08CmS/y4UbS1+8=;
	b=CpBay+T0XvWNawbLdkJy+W2zbGuOGezfIlSA8CkM6YP+8lPbLFqPo03xWdi07subav
	jh92wJx5L1FJo8U/18BJ2v557ERDTgHkpv8okeu52V3NfPmkYZTgjX+94Yh99w8tZouQ
	UwLEqET+HFO4V19GfSrAucHZxFs1SwsaeD5bI=
MIME-Version: 1.0
Received: by 10.182.231.100 with SMTP id tf4mr4975156obc.78.1321489777551;
	Wed, 16 Nov 2011 16:29:37 -0800 (PST)
Received: by 10.182.187.66 with HTTP; Wed, 16 Nov 2011 16:29:37 -0800 (PST)
In-Reply-To: <4EC14160.5020404@gmail.com>
References: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>
	<4EC14160.5020404@gmail.com>
Date: Thu, 17 Nov 2011 08:29:37 +0800
Message-ID: <CAAJw_ZsFcae4rATuK4oMNV7bJzVfAQd5_gJw1t7tXhR59S-zzQ@mail.gmail.com>
Subject: Re: boot/i386/pc/startup_raw.S:115: Error: attempt to move .org
	backwards
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Thu, 17 Nov 2011 00:29:41 -0000

2011/11/15 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 14.11.2011 15:46, Jeff Chua wrote:
>> I'm getting this error trying to compile grub2 from bzr. The bzr pull
>> prior to Nov 11 compiled ok.
>>
> Try increasing
> #define GRUB_KERNEL_I386_PC_NO_REED_SOLOMON_PART 0x6e0
> in include/grub/offsets.h, but keep it divisible by 8 and don't increase
> too much.

Vladimir,

I increased from 0x6e0 to 0x7f0 (the smallest that works) so it
compiled without any problem. Booted and it's stuck at the very first
grub notification "grub ...".


Jeff

