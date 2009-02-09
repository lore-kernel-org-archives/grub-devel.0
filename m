Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWZcW-0008Do-8j
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 12:08:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWZcU-0008AN-16
	for grub-devel@gnu.org; Mon, 09 Feb 2009 12:08:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWZcS-00088F-NE
	for grub-devel@gnu.org; Mon, 09 Feb 2009 12:08:29 -0500
Received: from [199.232.76.173] (port=48632 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWZcS-00087f-BC
	for grub-devel@gnu.org; Mon, 09 Feb 2009 12:08:28 -0500
Received: from aybabtu.com ([69.60.117.155]:56024)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LWZcS-0006VR-1M
	for grub-devel@gnu.org; Mon, 09 Feb 2009 12:08:28 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LWZX3-00026a-U8
	for grub-devel@gnu.org; Mon, 09 Feb 2009 18:02:55 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LWZbo-0006nf-Qx
	for grub-devel@gnu.org; Mon, 09 Feb 2009 18:07:48 +0100
Date: Mon, 9 Feb 2009 18:07:48 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090209170748.GB26034@thorin>
References: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
	<acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
	<20090209141234.GE4394@thorin>
	<acc911d90902090626h5677d9bbv7c2bfe7758b1e33f@mail.gmail.com>
	<20090209144344.GD4841@thorin>
	<a5d587fb0902090656q5872c835sd8c07dd84d962d50@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a5d587fb0902090656q5872c835sd8c07dd84d962d50@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub.efi x86_64 on Apple 64bit efi models - status of testing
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
X-List-Received-Date: Mon, 09 Feb 2009 17:08:30 -0000

On Mon, Feb 09, 2009 at 03:56:42PM +0100, Michal Suchanek wrote:
> >> So usb_keyboard is not loaded
> >> automatically or is it?
> >
> > No.  First we need it to be complete / stable and add support for EHCI
> > (btw, anyone feels like writing an EHCI driver?).
> 
> Is EHCi driver needed for keyboard support?
> 
> I was under the impression that keyboards always appear connected to
> the low-full speed root hub, not the hihg-speed one.

This would change things.  Can someone confirm?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


