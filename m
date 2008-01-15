Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEkKS-0008Dz-CX
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 06:51:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEkKQ-0008CT-JW
	for grub-devel@gnu.org; Tue, 15 Jan 2008 06:51:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEkKO-0008Av-QN
	for grub-devel@gnu.org; Tue, 15 Jan 2008 06:51:38 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEkKO-0008Ap-Ld
	for grub-devel@gnu.org; Tue, 15 Jan 2008 06:51:36 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEkKO-0004A4-6b
	for grub-devel@gnu.org; Tue, 15 Jan 2008 06:51:36 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEkKK-0004lv-IW
	for grub-devel@gnu.org; Tue, 15 Jan 2008 12:51:35 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEkIQ-0008H7-II
	for grub-devel@gnu.org; Tue, 15 Jan 2008 12:49:34 +0100
Date: Tue, 15 Jan 2008 12:49:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080115114934.GA31275@thorin>
References: <4735CDA9.4060501@t-online.de> <87fxx1hatm.fsf@xs4all.nl>
	<478BD609.1040307@t-online.de> <87wsqb2vgi.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87wsqb2vgi.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Use getopt_long() instead of argp_parse() in grub-emu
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
X-List-Received-Date: Tue, 15 Jan 2008 11:51:38 -0000


Done.

On Tue, Jan 15, 2008 at 12:13:01PM +0100, Marco Gerards wrote:
> Christian Franke <Christian.Franke@t-online.de> writes:
> 
> 
> [...]
> 
> > 2008-01-14  Christian Franke  <franke@computer.org>
> >
> > 	* util/grub-emu.c: Replace <argp.h> by <getopt.h>.
> > 	(argp_program_version): Remove variable.
> > 	(argp_program_bug_address): Likewise.
> > 	(options): Convert from struct argp_option to struct option.
> > 	(struct arguments): Remove.
> > 	(parse_opt): Remove.
> > 	(usage): New function.
> > 	(main): Replace struct args members by simple variables.
> > 	Replace argp_parse() by getopt_long().
> > 	Add switch to evaluate options.
> > 	Add missing "(...)" around root_dev in prefix string.
> 
> This can be committed.  If no one does this, I will do this when I
> have the time to do this.
> 
> --
> Marco
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


