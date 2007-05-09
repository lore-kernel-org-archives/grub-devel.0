Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HltnE-0005MT-8d
	for mharc-grub-devel@gnu.org; Wed, 09 May 2007 17:33:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HltnC-0005MI-4l
	for grub-devel@gnu.org; Wed, 09 May 2007 17:33:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HltnB-0005Lo-B7
	for grub-devel@gnu.org; Wed, 09 May 2007 17:33:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HltnB-0005Le-5j
	for grub-devel@gnu.org; Wed, 09 May 2007 17:33:49 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hltfv-0003MI-UL
	for grub-devel@gnu.org; Wed, 09 May 2007 17:26:20 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Hltfu-00062N-AZ
	for grub-devel@gnu.org; Wed, 09 May 2007 23:26:18 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HlthG-0006Iv-82
	for grub-devel@gnu.org; Wed, 09 May 2007 23:27:42 +0200
Date: Wed, 9 May 2007 23:27:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070509212741.GA24188@aragorn>
References: <20070505163013.GA13246@aragorn>
	<200705072118.51664.okuji@enbug.org>
	<20070508133629.GA20137@aragorn>
	<200705082209.49098.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200705082209.49098.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: pretty colors in gfxterm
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
X-List-Received-Date: Wed, 09 May 2007 21:33:50 -0000

On Tue, May 08, 2007 at 10:09:49PM +0200, Yoshinori K. Okuji wrote:
> On Tuesday 08 May 2007 15:36, Robert Millan wrote:
> > > I don't have much time, either, but I will refactor the menu code sooner
> > > or later. Once this is done, it wouldn't be too difficult to implement
> > > new intefaces for the menu.
> >
> > Other (perhaps easier) options that would also improve the situation are
> > "hiddenmenu" and splash image support.
> 
> I don't want to have ad-hoc features in GRUB 2. I have studied that ad-hoc 
> harms.

I tend to agree, but it doesn't necessarily have to be a "hiddenmenu" command.
It can be a "set hiddenmenu=1" variable, or whatever.  Is that what you meant?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


