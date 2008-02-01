Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKuPI-0000h5-KT
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2008 06:50:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKuPG-0000go-IW
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:50:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKuPE-0000gZ-2K
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:50:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKuPD-0000gW-UP
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:50:03 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKuPD-0003Vp-Iq
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:50:03 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKuPA-0008Qo-9c
	for grub-devel@gnu.org; Fri, 01 Feb 2008 12:50:02 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKuNP-0000KX-5e
	for grub-devel@gnu.org; Fri, 01 Feb 2008 12:48:11 +0100
Date: Fri, 1 Feb 2008 12:48:11 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080201114811.GA1126@thorin>
References: <20080129122733.GA24823@thorin> <87ve5bjz2j.fsf@xs4all.nl>
	<ca0f59980801300436t1675975fme1c6a897ea2657ee@mail.gmail.com>
	<200802011236.36583.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200802011236.36583.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 resets machine when reading from an xfs filesystem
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
X-List-Received-Date: Fri, 01 Feb 2008 11:50:07 -0000

On Fri, Feb 01, 2008 at 12:36:36PM +0100, Yoshinori K. Okuji wrote:
> On Wednesday 30 January 2008 13:36, Bean wrote:
> > > Do you have a more generic solution to this?  Something that can be
> > > compared with NESTED_FUNC_ATTR?  This is an i386 only bug...
> >
> > perhaps define NESTED_FUNC_ADDR2 as __attribute__ ((regparm(1)))  ?
> 
> Is it bad to just change the definition of NESTED_FUNC_ADDR to use regparm(1)? 
> I know that it is not optimal, but does anybody care?

I don't..

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


