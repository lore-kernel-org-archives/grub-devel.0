Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKkac-0003HA-Bb
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 20:21:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKkaa-0003Fb-Qi
	for grub-devel@gnu.org; Thu, 31 Jan 2008 20:21:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKkaZ-0003EN-18
	for grub-devel@gnu.org; Thu, 31 Jan 2008 20:21:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKkaY-0003EH-O1
	for grub-devel@gnu.org; Thu, 31 Jan 2008 20:21:06 -0500
Received: from spamproxy.conntrust.com ([200.162.222.11]
	helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JKkaY-0004X9-35
	for grub-devel@gnu.org; Thu, 31 Jan 2008 20:21:06 -0500
Received: (qmail 3493 invoked by uid 514); 31 Jan 2008 23:21:01 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5619. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 1.533232 secs); 01 Feb 2008 01:21:01 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	1.533232 secs Process 3437)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 31 Jan 2008 23:20:57 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Thu, 31 Jan 2008 23:20:57 -0200 (BRST)
Message-ID: <64787.201.21.145.69.1201828857.squirrel@webmail.sistemafenix.com.br>
In-Reply-To: <20080201005211.GA1185@thorin>
References: <61125.201.21.145.69.1201816431.squirrel@webmail.sistemafenix.com.br>
	<20080131221856.GA21803@thorin>
	<60851.201.21.145.69.1201819147.squirrel@webmail.sistemafenix.com.br>
	<20080131225429.GA23112@thorin>
	<63683.201.21.145.69.1201824323.squirrel@webmail.sistemafenix.com.br>
	<65113.201.21.145.69.1201824798.squirrel@webmail.sistemafenix.com.br>
	<20080201005211.GA1185@thorin>
Date: Thu, 31 Jan 2008 23:20:57 -0200 (BRST)
From: gilberto@sistemafenix.com.br
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.5
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
X-Priority: 3 (Normal)
Importance: Normal
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Gilberto -Problem Grub2 compilation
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
X-List-Received-Date: Fri, 01 Feb 2008 01:21:09 -0000

oot@fenix:/etc/apt# grub-install /dev/hda
cannot find a GRUB drive for /dev/ide/host0/bus0/target0/lun0/part4.
Auto-detection of a filesystem module failed.
Please specify the module with the option `--modules' explicitly.

Report bugs to <bug-grub@gnu.org>.
root@fenix:/etc/apt# grub-install --modules=ext3 /dev/hda
cannot find a GRUB drive for /dev/ide/host0/bus0/target0/lun0/part4.
grub-mkimage: error: cannot stat /usr/local/lib/grub/i386-pc/ext3.mod


Why happen this?
It's strange!!

Regards
Gilberto


 On Thu, Jan 31, 2008 at 10:13:18PM -0200, gilberto@sistemafenix.com.br
> wrote:
>> People already can resolv the problem with compilatin. I only need
>> libncurses5-dev
>
> Does it work now?
>
> Anyway, you don't have to build with --enable-grub-emu, that's an optional
> feature.
>
> --
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call… if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>






