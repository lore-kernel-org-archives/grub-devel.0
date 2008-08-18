Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KVDXt-000699-2h
	for mharc-grub-devel@gnu.org; Mon, 18 Aug 2008 18:49:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KVDXr-00068r-MS
	for grub-devel@gnu.org; Mon, 18 Aug 2008 18:49:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KVDXq-00068W-7G
	for grub-devel@gnu.org; Mon, 18 Aug 2008 18:49:51 -0400
Received: from [199.232.76.173] (port=35585 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KVDXq-00068P-4j
	for grub-devel@gnu.org; Mon, 18 Aug 2008 18:49:50 -0400
Received: from aybabtu.com ([69.60.117.155]:34993)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KVDXp-0000Sv-TD
	for grub-devel@gnu.org; Mon, 18 Aug 2008 18:49:50 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KVDPA-0006ib-Gy
	for grub-devel@gnu.org; Tue, 19 Aug 2008 00:40:52 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KVDWZ-0002r8-Jn
	for grub-devel@gnu.org; Tue, 19 Aug 2008 00:48:31 +0200
Date: Tue, 19 Aug 2008 00:48:31 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080818224831.GB10855@thorin>
References: <20080817203538.GA27181@thorin> <20080817204201.GA1940@thorin>
	<48A9A176.4000400@coresystems.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48A9A176.4000400@coresystems.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] cleanup in EFI Linux loader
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
X-List-Received-Date: Mon, 18 Aug 2008 22:49:51 -0000

On Mon, Aug 18, 2008 at 06:21:10PM +0200, Stefan Reinauer wrote:
> Robert Millan wrote:
> > On Sun, Aug 17, 2008 at 10:35:38PM +0200, Robert Millan wrote:
> >   
> >> -  grub_printf ("   [Linux-EFI, setup=0x%x, size=0x%x]\n",
> >> +  grub_printf ("   [Linux, setup=0x%x, size=0x%x]\n",
> >>     
> >
> > I looked at the other Linux loaders, and to be consistent this would have to
> > be "Linux-bzImage" instead.  I propose using that then
> What about printing the Linux version number there?

Not bad.  If we do this, I suppose we'll also want to do the same for the
other Linux loaders.

What does everyone think?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


