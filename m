Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVtpG-0001wM-R1
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 15:30:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVtpF-0001vF-2P
	for grub-devel@gnu.org; Sat, 07 Feb 2009 15:30:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVtpA-0001po-JZ
	for grub-devel@gnu.org; Sat, 07 Feb 2009 15:30:52 -0500
Received: from [199.232.76.173] (port=53639 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVtpA-0001pg-Dl
	for grub-devel@gnu.org; Sat, 07 Feb 2009 15:30:48 -0500
Received: from aybabtu.com ([69.60.117.155]:56453)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVtpA-00053y-40
	for grub-devel@gnu.org; Sat, 07 Feb 2009 15:30:48 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVtjy-0005zn-5H
	for grub-devel@gnu.org; Sat, 07 Feb 2009 21:25:26 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVtog-0000lI-1U
	for grub-devel@gnu.org; Sat, 07 Feb 2009 21:30:18 +0100
Date: Sat, 7 Feb 2009 21:30:18 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090207203017.GF988@thorin>
References: <9f50a7a00901041945j566980c2t3fcc0390a092e24d@mail.gmail.com>
	<9f50a7a00901041955m2f1c9169mecef3aa7d4b83285@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9f50a7a00901041955m2f1c9169mecef3aa7d4b83285@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Building a steady release cycle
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
X-List-Received-Date: Sat, 07 Feb 2009 20:30:53 -0000

On Sun, Jan 04, 2009 at 09:55:13PM -0600, Jerone Young wrote:
> 
> Also Robert Millan has done a great job keeping things going (just had to
> say that).

Thank you!  But I never have as much time as I'd like to :-/

> >         The main features that seem to be on everyones mind (from what I
> > see is):
> >                      - stable x86 & x86-64 support
> >                              - have some testing matrix for crazy old
> > bioses that don't work and some quirk is needed
> >                      - ability to boot grub2 from a CD (to replace
> > isolinux)
> >                      - More of a test matrix for features
> >                              - LVM booting work?
> >                              - RAID ?
> >                              - RAID + LVM work?
> >                      - EFI support
> >
> >          Some other features:
> >                      - UUID support
> >                      - loop
> >                      - ntfs

Note that we have a document to keep track of these things (was it NEWS?).
If stuff is missing you could update it there.

Re: doing releases, currently only Marco or Okuji have permissions for that,
and in practice I think only Okuji has done it.  You'd have to speak with
them if you want to be added.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


