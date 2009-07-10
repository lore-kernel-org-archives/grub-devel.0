Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPJdh-0002ZG-Jg
	for mharc-grub-devel@gnu.org; Fri, 10 Jul 2009 13:12:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPJdg-0002Ye-5s
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:12:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPJda-0002W8-Qk
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:11:58 -0400
Received: from [199.232.76.173] (port=38198 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPJda-0002W1-GX
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:11:54 -0400
Received: from mx20.gnu.org ([199.232.41.8]:37083)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MPJdZ-0002Ej-W3
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:11:54 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MPJdZ-0003rV-B3
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:11:53 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MPIYo-0001pt-DM
	for grub-devel@gnu.org; Fri, 10 Jul 2009 18:02:54 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MPJdR-0004TL-92
	for grub-devel@gnu.org; Fri, 10 Jul 2009 19:11:45 +0200
Date: Fri, 10 Jul 2009 19:11:45 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090710171145.GB17114@thorin>
References: <ca0f59980907020148l2028fb3fl706fecc7d8d00f4d@mail.gmail.com>
	<20090704201846.GD27480@thorin>
	<ca0f59980907042013r468ae1a6g668110fcf3f0c4e1@mail.gmail.com>
	<20090707183933.GA14645@thorin> <1247033954.2895.9.camel@ct>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1247033954.2895.9.camel@ct>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 1)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Some ideas about new features of grub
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
X-List-Received-Date: Fri, 10 Jul 2009 17:12:00 -0000

On Wed, Jul 08, 2009 at 02:19:14AM -0400, Pavel Roskin wrote:
> On Tue, 2009-07-07 at 20:39 +0200, Robert Millan wrote:
> 
> > > With LUA, we can have a more user friendly interface. I like way rEFIt
> > > works, it doesn't require configuration. At runtime, it detects os and
> > > shows an icon for each of them. We can achieve similar goal using lua.
> > > Of course, advanced user can write the menu manually, but for most
> > > user, a smart auto-generated menu may be more appealing.
> > 
> > But we have grub-mkconfig for that.  This is what distributions shipping
> > GRUB are using.
> 
> That's what distributions shipping GRUB2 are using.  Fedora is totally
> unaware of grub-mkconfig, so I have to rerun it every time I install a
> new kernel.
> 
> grub-mkconfig won't pick up all filesystems, mounted and unmounted.

It will if you install os-prober.  I think os-prober is only available on
debian yet, but it's not debian-specific.

> And let's not forget about recovery disks.  That's where lua would
> really shine.

Yes, it's a nice feature.  But it's not what most people will use GRUB for.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


