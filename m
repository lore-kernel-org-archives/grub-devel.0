Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHe5e-000149-Tw
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 06:48:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHe5c-00011m-QP
	for grub-devel@gnu.org; Wed, 23 Jan 2008 06:48:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHe5b-00010U-Pt
	for grub-devel@gnu.org; Wed, 23 Jan 2008 06:48:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHe5b-00010D-IZ
	for grub-devel@gnu.org; Wed, 23 Jan 2008 06:48:19 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JHe5b-0004dZ-7w
	for grub-devel@gnu.org; Wed, 23 Jan 2008 06:48:19 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JHe5a-00055j-1c
	for grub-devel@gnu.org; Wed, 23 Jan 2008 12:48:18 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JHe49-00076T-AV
	for grub-devel@gnu.org; Wed, 23 Jan 2008 12:46:49 +0100
Date: Wed, 23 Jan 2008 12:46:49 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080123114649.GD27060@thorin>
References: <1199325544.11143.104.camel@latsun.main.fg>
	<20080103114515.GA6613@thorin> <877ii0rctk.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <877ii0rctk.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] grub-probe && FreeBSD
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
X-List-Received-Date: Wed, 23 Jan 2008 11:48:21 -0000

On Wed, Jan 23, 2008 at 12:39:03PM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > On Wed, Jan 02, 2008 at 08:59:04PM -0500, Francis Gendreau wrote:
> >> 
> >> Also, if someone can email-me how to uses diff so I can create patch in
> >> a single file, it would be greatly appreciated. :)
> >
> >   diff -urp grub.old grub.new
> >
> > -r for recursive.
> >
> > -u is needed to prevent everyone's eyes from bleeding (for some odd reason,
> > everyone prefers this but is still not the default).
> >
> > -p is often preferred in this list to track which functions you changed.
> >
> > Please resend your patch with the new params, it'll make it easier to review
> > it.
> >
> > Also, remember to include a ChangeLog entry describing it.
> 
> No patch yet, or did I miss something?

No _new_ patch.  There's a patch, but it's split in several files and run
without -u.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


