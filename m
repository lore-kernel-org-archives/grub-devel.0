Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KrvxQ-0003nP-Ct
	for mharc-grub-devel@gnu.org; Mon, 20 Oct 2008 10:42:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KrvxO-0003ms-Ie
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:42:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KrvxN-0003mg-4o
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:42:05 -0400
Received: from [199.232.76.173] (port=41756 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KrvxN-0003md-08
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:42:05 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:51012)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KrvxM-0005dQ-LV
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:42:05 -0400
Received: from [85.180.48.255] (e180048255.adsl.alicedsl.de [85.180.48.255])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1KrvxL1ySp-00019A; Mon, 20 Oct 2008 16:42:03 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1224513387.3603.11.camel@fz.local>
References: <8753f9c00810200723g17a956ddk8256fdf633ad7872@mail.gmail.com>
	<1224513387.3603.11.camel@fz.local>
Content-Type: text/plain
Date: Mon, 20 Oct 2008 16:42:02 +0200
Message-Id: <1224513722.3603.13.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19FyWEGDjGMF4CmLbWGxZWjPJctaNTd1wqM3Ie
	kvg20icRRst4XoAEShds2tU7h2VUd8pR6ufh5HVht1udrfQ/IH
	//LMTFUWgg+fm9BOljmhTorjL2X33m5
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6? (barebone, rare!)
Subject: Re: Fwd: Boot Problem in Grub 1.96 ?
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
X-List-Received-Date: Mon, 20 Oct 2008 14:42:07 -0000

Am Montag, den 20.10.2008, 16:36 +0200 schrieb Felix Zielcke:
> Am Montag, den 20.10.2008, 19:53 +0530 schrieb Donn Khanna:
> > I have Now Successfully installed grub version 1.96 and there's also
> > the menu like in 0.97 to boot. I got this menu after running
> > update-grub command. Now I updated the grub.cfg (similar to grub.conf
> > in v 0.97) as per rules in the official documentation website:
> 
> You should use the SVN version which is much more recent and bugfree
> then the 1.96 release version from february
> To generate grub.cfg you can use `grub-mkconfig -o /boot/grub/grub.cfg'
> with SVN version or if you want to keep 1.96 release then with
> `update-grub' script.

Oh and you can install `os-prober' so windows gets added to grub.cfg
too.



