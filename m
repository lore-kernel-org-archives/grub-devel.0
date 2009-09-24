Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqtB1-0003Ab-BT
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 14:36:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqtAz-0003A0-Qm
	for grub-devel@gnu.org; Thu, 24 Sep 2009 14:36:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqtAu-00038Q-MI
	for grub-devel@gnu.org; Thu, 24 Sep 2009 14:36:21 -0400
Received: from [199.232.76.173] (port=60760 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqtAu-00038I-Ca
	for grub-devel@gnu.org; Thu, 24 Sep 2009 14:36:16 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:48840)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MqtAt-0004UK-Tm
	for grub-devel@gnu.org; Thu, 24 Sep 2009 14:36:16 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8OIaCVs043064
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 20:36:12 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 67C7F164D70
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 20:36:12 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 10341-02 for <grub-devel@gnu.org>;
	Thu, 24 Sep 2009 20:36:08 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id D0794164D08
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 20:36:08 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id AE9461C0C19
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 20:36:08 +0200 (CEST)
Message-ID: <4ABBBC1B.7020102@zbh.uni-hamburg.de>
Date: Thu, 24 Sep 2009 20:36:11 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090923)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<4AB8E0DE.4040908@zbh.uni-hamburg.de>	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>	<4AB8EA28.5010209@zbh.uni-hamburg.de>	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>	<4AB90A90.7000703@zbh.uni-hamburg.de>	<1253641375.2840.32.camel@fz.local>	<4AB90F3F.7020904@zbh.uni-hamburg.de>	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>	<4AB92F99.3020302@zbh.uni-hamburg.de>
	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>
In-Reply-To: <ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
Subject: Re: Grub2 and Efi (MacBook 5,1)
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
X-List-Received-Date: Thu, 24 Sep 2009 18:36:22 -0000

> Hi,
> 
> The following modules should be enough:
> 
> minicmd part_msdos part_gpt fat ext2 hfsplus ntfs reiserfs xfs iso9660
> ls search loopback linux chain reboot halt appleldr help configfile
> hexdump loadbios fixvideo sh
> 

Yeah, it works! Thanks' a lot. I built the new grub.efi as you suggested
and now I'm able to boot using efi.

Now for the next problems ;-)
I do not see any messages while booting. Just grub-menu, some lines
about booting with command list, next thing that appears on the screen
is the x-server. Same for shutdown.

Next thing I'll test: How is the Nvidia 9400M performing after booting
with efi.

greetings,

Stefan



