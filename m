Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkKNR-0002FZ-CF
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2008 11:09:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkKNP-0002FT-Mp
	for grub-devel@gnu.org; Mon, 29 Sep 2008 11:09:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkKNO-0002F1-I4
	for grub-devel@gnu.org; Mon, 29 Sep 2008 11:09:30 -0400
Received: from [199.232.76.173] (port=41354 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkKNO-0002Ey-Dn
	for grub-devel@gnu.org; Mon, 29 Sep 2008 11:09:30 -0400
Received: from aybabtu.com ([69.60.117.155]:41513)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KkKNN-0007tb-PH
	for grub-devel@gnu.org; Mon, 29 Sep 2008 11:09:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KkKAR-0001r1-Id
	for grub-devel@gnu.org; Mon, 29 Sep 2008 16:56:07 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KkKLb-0003Ve-Gg
	for grub-devel@gnu.org; Mon, 29 Sep 2008 17:07:39 +0200
Date: Mon, 29 Sep 2008 17:07:39 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080929150739.GC12979@thorin>
References: <20080928200814.GA20816@thorin>
	<460f92b70809290131g5f1ffb7rc1bb32589ea971a8@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <460f92b70809290131g5f1ffb7rc1bb32589ea971a8@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: strange iso9660 bug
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
X-List-Received-Date: Mon, 29 Sep 2008 15:09:31 -0000

On Mon, Sep 29, 2008 at 11:31:29AM +0300, Urja Rannikko wrote:
> On Sun, Sep 28, 2008 at 11:08 PM, Robert Millan <rmh@aybabtu.com> wrote:
> >
> > Hi,
> >
> > I was having a look at this iso9660 image:
> >
> >  http://syllable.info/Syllable-0.6.4-LiveCD-1.1.iso.bz2
> >
> > and GRUB seems to behave strangely with it.  When its contents are listed by
> > Linux, GRUB Legacy or isoinfo, you get a long list (the "real" data), but
> > when they're listed by GRUB 2, you get a short list with only 3 files:
> >
> >  - autorun.inf
> >  - some *.ico file
> >  - readme.txt
> >
> 
> One gets those for windows files in linux by doing:
> mount -o loop,norock -t iso9660 /tmp/syllable.iso /mnt/loop
> (that was my command line, YMMV)
> 
> So i think that you need to support rockridge extensions to see the
> for linux content.

Yup, that was it.

So anyone feels like hacking rockridge?  :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


