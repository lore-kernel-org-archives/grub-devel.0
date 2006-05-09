Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FdQ2I-00070w-Fv
	for mharc-grub-devel@gnu.org; Tue, 09 May 2006 07:05:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FdQ2F-000702-Pe
	for grub-devel@gnu.org; Tue, 09 May 2006 07:05:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FdQ2E-0006zK-1x
	for grub-devel@gnu.org; Tue, 09 May 2006 07:05:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FdQ2D-0006zH-UG
	for grub-devel@gnu.org; Tue, 09 May 2006 07:05:45 -0400
Received: from [155.198.5.114] (helo=mr4.cc.ic.ac.uk)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FdQ3G-0001ZN-GW
	for grub-devel@gnu.org; Tue, 09 May 2006 07:06:50 -0400
Received: from icexp4.cc.ic.ac.uk ([155.198.3.44] helo=icex.imperial.ac.uk)
	by mr4.cc.ic.ac.uk with smtp (Exim 4.51) id 1FdQ2C-0003PQ-2d
	for grub-devel@gnu.org; Tue, 09 May 2006 12:05:44 +0100
Received: from [155.198.117.83] ([155.198.117.83]) by icex.imperial.ac.uk with
	Microsoft SMTPSVC(6.0.3790.1830); Tue, 9 May 2006 12:05:35 +0100
Message-ID: <4460777F.1030203@imperial.ac.uk>
Date: Tue, 09 May 2006 12:05:35 +0100
From: vincent guffens <v.guffens@imperial.ac.uk>
User-Agent: Debian Thunderbird 1.0.7 (X11/20051017)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <000001c6732c$a18d38e0$0b00a8c0@yoda>
In-Reply-To: <000001c6732c$a18d38e0$0b00a8c0@yoda>
X-Enigmail-Version: 0.93.0.0
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 09 May 2006 11:05:35.0354 (UTC)
	FILETIME=[7F1CADA0:01C67358]
Subject: Re: RE : RE : grub-emu state of the art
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
X-List-Received-Date: Tue, 09 May 2006 11:05:48 -0000

Eric Salomé wrote:
> Hi folks,
> 
>  
> 
> This email to explain how I worked on grub-emu module loading, the
> choices I have made (for now) and the diff from grub-1.93 delivery.
> Marco asked me for details (well, that will make it a pretty long email
> :-)).
> 
>  
> 
> I worked only on the i386-pc architecture but I believe same steps will
> lead to a working grub-emu with module loading on powerpc architecture
> (though I can't do that myself).
> 
>  
> 
> I’ve got results : My modules are loading fine, but That may be by
> chance :-)
> 
> (I still have great doubts about memory management).

I did not look at your attachment so I am not sure what your are
speaking about but I wonder why you mention memory management ? Memory
management in grub-emu isn't done with the usual malloc and free ?


