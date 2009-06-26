Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MKAq6-0008SQ-QF
	for mharc-grub-devel@gnu.org; Fri, 26 Jun 2009 08:47:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MKAq4-0008Ri-GJ
	for grub-devel@gnu.org; Fri, 26 Jun 2009 08:47:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MKApz-0008Pv-Fu
	for grub-devel@gnu.org; Fri, 26 Jun 2009 08:47:31 -0400
Received: from [199.232.76.173] (port=45597 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MKApz-0008Pp-Ce
	for grub-devel@gnu.org; Fri, 26 Jun 2009 08:47:27 -0400
Received: from aybabtu.com ([69.60.117.155]:35478)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MKApy-0002h5-UD
	for grub-devel@gnu.org; Fri, 26 Jun 2009 08:47:27 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MK9ma-000462-EP
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:39:52 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MKApt-0003Lv-RF
	for grub-devel@gnu.org; Fri, 26 Jun 2009 14:47:21 +0200
Date: Fri, 26 Jun 2009 14:47:21 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090626124721.GA12862@thorin>
References: <d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
	<20090625212047.GA27921@pina.cat> <1245985742.23442.249.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245985742.23442.249.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Fri, 26 Jun 2009 12:47:32 -0000

On Thu, Jun 25, 2009 at 11:09:02PM -0400, Pavel Roskin wrote:
> 
> My main concern is the size of the files we install in /boot/grub.  It's
> approaching one megabyte already,

We don't need to do that just because of OFW.  I think the approach of
installing /boot/grub/ to that tiny filesystem is just wrong (yes, this
is my fault ;-)).  We could just install core.img there and put
/boot/grub/ in the standard filesystem.

> But installing all *.mo files to /boot/grub would be an overkill in many
> cases.  I think copying the file for the current language should be
> enough.  The same language should be specified in grub.cfg when it's
> generated.

Yes.  We can only support one language anyway (the system-wide language,
which is what grub-mkconfig will use when generating strings for grub.cfg).

Also, if *.mo files contain plain text, compression would work well on
them.  They could be gzipped.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


