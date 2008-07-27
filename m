Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KN5X3-0006Yp-PW
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2008 08:39:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KN5X2-0006Yk-BE
	for grub-devel@gnu.org; Sun, 27 Jul 2008 08:39:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KN5Wz-0006YM-VL
	for grub-devel@gnu.org; Sun, 27 Jul 2008 08:39:23 -0400
Received: from [199.232.76.173] (port=49099 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KN5Wz-0006YJ-KV
	for grub-devel@gnu.org; Sun, 27 Jul 2008 08:39:21 -0400
Received: from aybabtu.com ([69.60.117.155]:45388)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KN5Wz-00050p-6d
	for grub-devel@gnu.org; Sun, 27 Jul 2008 08:39:21 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KN5QZ-0001Uh-Pl
	for grub-devel@gnu.org; Sun, 27 Jul 2008 14:32:47 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KN5Vr-0003aH-80
	for grub-devel@gnu.org; Sun, 27 Jul 2008 14:38:11 +0200
Date: Sun, 27 Jul 2008 14:38:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080727123811.GB11242@thorin>
References: <ca0f59980807250028r1a1f7632ka14f3a21481092f2@mail.gmail.com>
	<20080725205123.GG18149@thorin>
	<ca0f59980807252123n3e4d4ff7y18eeeb26cba5160d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980807252123n3e4d4ff7y18eeeb26cba5160d@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Ignore case when opening files in FAT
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
X-List-Received-Date: Sun, 27 Jul 2008 12:39:24 -0000

On Sat, Jul 26, 2008 at 12:23:24PM +0800, Bean wrote:
> On Sat, Jul 26, 2008 at 4:51 AM, Robert Millan <rmh@aybabtu.com> wrote:
> > On Fri, Jul 25, 2008 at 03:28:45PM +0800, Bean wrote:
> >> Hi,
> >>
> >> As FAT is basically a case insensitive file system, we should ignore
> >> case when opening files.
> >
> > I don't agree with this.  FAT itself just stores names in ASCII, which
> > provides both cases.  It's up to the reader whether to be case sensitive
> > or not (btw I recall this was discussed before).
> >
> > IMHO, case unsensitivity is a bug.  It's only included in EFI for legacy
> > reasons.
> 
> We also need to consider scripts, like update-grub. It retrieve
> pathname using host os. We need to be sure grub can read those
> pathname. Our fat driver uses the same scheme as linux, which convert
> all uppercase name to lowercase, but it doesn't match windows, which
> preserves them.

Argh, you're right.  Linux is messing up the case!  This is so annoying.

Oh well..

> FAT can have long filename, which preserve case. The problem is when
> long filename is not used, in that case, it store them in 8.3 format,
> which uses all uppercase.

You just managed to convince me that FAT is far worse than I initially
thought.

Anyway, please have GRUB deal with this madness as you see fit.  I don't
care anymore.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


