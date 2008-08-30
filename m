Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZPoe-0008L7-PY
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 08:44:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZPoO-0008AE-BE
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:44:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZPoJ-00088x-Nz
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:44:11 -0400
Received: from [199.232.76.173] (port=45755 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZPoJ-00088q-AG
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:44:11 -0400
Received: from aybabtu.com ([69.60.117.155]:44779)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KZPoI-0000fh-RO
	for grub-devel@gnu.org; Sat, 30 Aug 2008 08:44:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KZPeS-00070x-Og
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:34:01 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KZPmv-0001iN-DZ
	for grub-devel@gnu.org; Sat, 30 Aug 2008 14:42:45 +0200
Date: Sat, 30 Aug 2008 14:42:45 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080830124245.GJ16775@thorin>
References: <1219943377.4598.56.camel@fz.local> <20080830120153.GG16775@thorin>
	<1220099792.21696.9.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1220099792.21696.9.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] new static const char[] modname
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
X-List-Received-Date: Sat, 30 Aug 2008 12:44:18 -0000

On Sat, Aug 30, 2008 at 02:36:32PM +0200, Felix Zielcke wrote:
> Am Samstag, den 30.08.2008, 14:01 +0200 schrieb Robert Millan:
> 
> > I think the idea with this was to unify the strings for grub_dprintf calls;
> > your patch goes a bit further and also puts other sort of strings to share
> > the same variable.
> > 
> > I think that's a bit dangerous, since changes intended for one use of the
> > variable could collaterally affect the rest in subtle ways.  And it's not
> > that useful in code size anyway.
> 
> Oh right, but then modname seems to be a bit the wrong name,
> if it should ony be used for grub_dprintf.
> For example the i386-pc biosdisc.c uses grub_dprintf("disk") and
> partmap/pc.c uses "partition"
> 
> What about moddebugname or something like that then?

grub_dprintf itself refers to that as "condition".  I'd personally prefer
"channel" though.  What do others think?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


