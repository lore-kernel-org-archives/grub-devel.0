Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IfeEc-00082R-VY
	for mharc-grub-devel@gnu.org; Wed, 10 Oct 2007 12:16:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IfeEa-00080u-Lu
	for grub-devel@gnu.org; Wed, 10 Oct 2007 12:16:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IfeEZ-0007zC-8V
	for grub-devel@gnu.org; Wed, 10 Oct 2007 12:16:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IfeEZ-0007yw-3S
	for grub-devel@gnu.org; Wed, 10 Oct 2007 12:16:31 -0400
Received: from mail.station1.mxsweep.com ([212.147.136.149]
	helo=smtp2.mxsweep.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <P@draigBrady.com>) id 1IfeEX-00051M-RE
	for grub-devel@gnu.org; Wed, 10 Oct 2007 12:16:30 -0400
Received: from yzordderrex.lincor.com ([212.17.35.167]) by smtp2.mxsweep.com
	with Microsoft SMTPSVC(6.0.3790.3959); 
	Wed, 10 Oct 2007 15:44:49 +0000
Received: from jumpgate ([84.203.137.218] helo=[192.168.2.25])
	by yzordderrex.lincor.com with asmtp (Exim 3.35 #1 (Debian))
	id 1Ifdir-0001Fn-00; Wed, 10 Oct 2007 16:43:45 +0100
Message-ID: <470CF323.5000109@draigBrady.com>
Date: Wed, 10 Oct 2007 16:43:31 +0100
From: =?ISO-8859-1?Q?P=E1draig_Brady?= <P@draigBrady.com>
User-Agent: Thunderbird 2.0.0.6 (X11/20070919)
MIME-Version: 1.0
To: myfreneticvisions-grub@yahoo.it
References: <738985.11464.qm@web28107.mail.ukl.yahoo.com>
In-Reply-To: <738985.11464.qm@web28107.mail.ukl.yahoo.com>
X-Enigmail-Version: 0.95.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 10 Oct 2007 15:44:49.0890 (UTC)
	FILETIME=[7DFC3C20:01C80B54]
X-CTCH-RefID: str=0001.0A010206.470CF332.00C3:SCCEO7923,ss=1,fgs=0
X-MXUniqueID: e5512222-31d8-4963-9556-80f1ae3df24d
X-MXSweep-Threat: Clean
X-Detected-Kernel: Windows 2000 SP4, XP SP1+
X-Greylist: delayed 1954 seconds by postgrey-1.27 at monty-python;
	Wed, 10 Oct 2007 12:16:27 EDT
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: help to understand grub steps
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
X-List-Received-Date: Wed, 10 Oct 2007 16:16:32 -0000

myfreneticvisions-grub@yahoo.it wrote:
> hello everyone!
> i have a few questions about grub steps!
> i know that when i start the pc:
> 1-the cpu loads the bios
> 2-bios controls that every component is functional and loads the stage 1
> that is stored in the MBR
> 3-stage 1 loads the stage 2 that is stored somewhere in the hd
> 4-stage 2 show to the user the Operating systems available and let the
> user select the one he wants, then it loads Kernel, initrd and other
> stuf related to the OS selected.
>  
> these steps are right?
>  
> i know that exists also a stage 1.5 placed after the bios step
>  
> 2-bios loads stage 1.5 when the stage 1 stored in MBR is not available
> (why not?), stage 1.5 is located exactly after the MBR and once loaded
> it reads and load the stage 2 and so on...
>  
> is it right?

This might help:
http://www.pixelbeat.org/docs/disk/

Pádraig.


