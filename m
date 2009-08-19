Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdmzh-00010L-NO
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 11:22:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdmzf-00010G-Pd
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:22:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdmzb-0000x2-4R
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:22:31 -0400
Received: from [199.232.76.173] (port=59498 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdmza-0000wz-TZ
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:22:26 -0400
Received: from mx20.gnu.org ([199.232.41.8]:53908)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mdmza-0004ob-Ba
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:22:26 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MdmzZ-00014g-J0
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:22:25 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MdmzY-0007TA-TN
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:22:25 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MdmzY-00026X-BM
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:22:24 +0200
Date: Wed, 19 Aug 2009 17:22:24 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090819152224.GD7859@thorin>
References: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
	<20090817134639.GJ32551@thorin>
	<ca0f59980908180626y644dd5b9idc64e0f424fb11ba@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980908180626y644dd5b9idc64e0f424fb11ba@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [GITGRUB] FB driver for EFI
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
X-List-Received-Date: Wed, 19 Aug 2009 15:22:32 -0000

On Tue, Aug 18, 2009 at 09:26:45PM +0800, Bean wrote:
> Hi,
> 
> Here is the raw patch.

Thanks.  Was efi_fb.c written from scratch, or copied/refurbished from another
part of GRUB ?  It's ok either way, but we need to know about it.  Would you
please send a ChangeLog entry where this is referenced?

(and in general, please include ChangeLog entries when submitting patches)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


