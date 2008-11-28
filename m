Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L6AAM-0003hz-Qe
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 15:42:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L6AAK-0003gt-EM
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:42:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L6AAJ-0003gR-Ns
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:42:16 -0500
Received: from [199.232.76.173] (port=49728 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L6AAJ-0003gM-HZ
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:42:15 -0500
Received: from aybabtu.com ([69.60.117.155]:46454)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1L6AAJ-0008Ad-4n
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:42:15 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1L6A7K-0008MU-2U
	for grub-devel@gnu.org; Fri, 28 Nov 2008 21:39:10 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1L6A9h-0003U2-SS
	for grub-devel@gnu.org; Fri, 28 Nov 2008 21:41:37 +0100
Date: Fri, 28 Nov 2008 21:41:37 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081128204137.GB13026@thorin>
References: <1227885703.7095.16.camel@manoel-laptop>
	<20081128195939.GE7980@thorin>
	<1227903072.19951.1.camel@manoel-laptop>
	<20081128201736.GH7980@thorin>
	<1227904222.19951.9.camel@manoel-laptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1227904222.19951.9.camel@manoel-laptop>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: ld option --build-id=none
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
X-List-Received-Date: Fri, 28 Nov 2008 20:42:16 -0000

On Fri, Nov 28, 2008 at 06:30:22PM -0200, Manoel Rebelo Abranches wrote:
> Its not necessary when creating the .o object files, only when linking
> then to create the final kern.elf.
> That is done changing the variable  kernel_elf_LDFLAGS in
> conf/powerpc-ieee1275.rmk.
> 
> but I dont know how to use the grub_cv_prog_ld_build_id_none variable in
> aclocal.m4 to change kernelelf_LDFLAGS in the conf/powerpc-ieee1275.rm
> file.

Look in genmk.rb.  The "class Image" stanza adds a "-R .note.gnu.build-id"
to objcopy, which gets rid of the build-id for *.img files on i386-pc.

For ELF images, I think you need something similar in "class Program".

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


