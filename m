Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mrri8-0000Xe-Nt
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 07:14:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mrri7-0000XF-Jc
	for grub-devel@gnu.org; Sun, 27 Sep 2009 07:14:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mrri2-0000VX-GL
	for grub-devel@gnu.org; Sun, 27 Sep 2009 07:14:34 -0400
Received: from [199.232.76.173] (port=60194 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mrri2-0000VS-Ab
	for grub-devel@gnu.org; Sun, 27 Sep 2009 07:14:30 -0400
Received: from moutng.kundenserver.de ([212.227.17.10]:63771)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mrri1-0002Y7-Qj
	for grub-devel@gnu.org; Sun, 27 Sep 2009 07:14:30 -0400
Received: from [85.180.3.117] (e180003117.adsl.alicedsl.de [85.180.3.117])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MOTPZ-1Mm6wT1w4z-005Zfd; Sun, 27 Sep 2009 13:14:28 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4ABF485A.6030207@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<4AB8E0DE.4040908@zbh.uni-hamburg.de>
	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>
	<4AB8EA28.5010209@zbh.uni-hamburg.de>
	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>
	<4AB90A90.7000703@zbh.uni-hamburg.de>	<1253641375.2840.32.camel@fz.local>
	<4AB90F3F.7020904@zbh.uni-hamburg.de>
	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>
	<4AB92F99.3020302@zbh.uni-hamburg.de>
	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>
	<4ABBBC1B.7020102@zbh.uni-hamburg.de>	<4ABE0A5A.7020709@zbh.uni-hamburg.de>
	<4ABE245E.5030909@gmail.com> <4ABE71A6.6000707@zbh.uni-hamburg.de>
	<1253995266.4058.6.camel@fz.local> <4ABE7E32.70604@zbh.uni-hamburg.de>
	<1254047950.2872.1.camel@fz.local>
	<4ABF485A.6030207@zbh.uni-hamburg.de>
Content-Type: text/plain; charset="UTF-8"
Date: Sun, 27 Sep 2009 13:14:27 +0200
Message-Id: <1254050067.2872.2.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18VTfXt+x8PhOBWT4LaChzPH4ecNlobw1AI0K7
	Ez3EmsQV3EKtqG7A6vxKGe1EPR76AMYIzyFrbQuGG2YahFSmkg
	+6fGKUMA6IoNhVgT7E7Cw==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 27 Sep 2009 11:14:36 -0000

Am Sonntag, den 27.09.2009, 13:11 +0200 schrieb Stefan Bienert:
> >>>>  Where do I get it from? 
> >>> grub-probe -t fs_uuid /
> >>> or grub-probe -t fs_uuid -d /dev/sda1
> >>>
> >>>> How do I incorporate this into
> >>>> grub.cg?
> >>> search --set --fs-uuid abc-123...
> >> Just for the sake of completion: abc-123.../path/to/kernel?
> 
> > No. If you use --fs-uuid instead of --file then you use the UUID.
> > I thought it would be clear, to just use the UUID value grub-probe tells
> > you. Without any path appended to it.
> 
> OK, after search-setting the UUID I just load the kernel as usual?

Yes.


-- 
Felix Zielcke
Proud Debian Maintainer



