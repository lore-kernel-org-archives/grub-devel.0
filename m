Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2NXZ-0002TZ-SH
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 05:38:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2NXX-0002Rq-MJ
	for grub-devel@gnu.org; Sat, 31 May 2008 05:38:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2NXV-0002QX-Tq
	for grub-devel@gnu.org; Sat, 31 May 2008 05:38:19 -0400
Received: from [199.232.76.173] (port=56548 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2NXV-0002QN-Ii
	for grub-devel@gnu.org; Sat, 31 May 2008 05:38:17 -0400
Received: from aybabtu.com ([69.60.117.155]:52297)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K2NXV-0001fT-BV
	for grub-devel@gnu.org; Sat, 31 May 2008 05:38:17 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K2NWz-0004t9-17
	for grub-devel@gnu.org; Sat, 31 May 2008 11:37:45 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K2NXJ-0001oR-Uu
	for grub-devel@gnu.org; Sat, 31 May 2008 11:38:05 +0200
Date: Sat, 31 May 2008 11:38:05 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080531093805.GB6619@thorin>
References: <20080530212032.GA1672@thorin> <1212186232.18496.16.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1212186232.18496.16.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: backwards compatibility in grub.cfg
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
X-List-Received-Date: Sat, 31 May 2008 09:38:20 -0000

On Fri, May 30, 2008 at 06:23:52PM -0400, Pavel Roskin wrote:
> On Fri, 2008-05-30 at 23:20 +0200, Robert Millan wrote:
> > Hi,
> > 
> > I'm adding this to the Debian package.  We need this for backwards
> > compatibility in case the new update-grub is used in combination with an
> > older install of GRUB in /boot/grub (which will surely happen a lot).
> > 
> > I'm wondering if it makes sense to commit this in official GRUB too.
> 
> I think it's a good idea.  Suppose that UUID changes for whatever
> reason.  Then it would be a fallback.
> 
> Maybe we could put a conditional into grub.cfg:
> 
> if !search --fs-uuid ...
>   set root=...
> fi
> 
> Just make sure that the old GRUB will actually grok it.

Yeah, that would be the "nice" way to do it, but it doesn't work.  And the
funny thing is, that if we fix it and start using it, it defeats the point of
backwards compatibility :-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


