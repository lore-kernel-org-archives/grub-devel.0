Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfBPW-0004rC-NA
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:38:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfBPU-0004nm-9p
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:38:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfBPP-0004if-Os
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:38:55 -0400
Received: from [199.232.76.173] (port=60814 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfBPP-0004ic-Jt
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:38:51 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:59063 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfBPP-0003rw-72
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:38:51 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfBPM-000897-Gt
	for grub-devel@gnu.org; Sun, 23 Aug 2009 13:38:48 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfBPL-0005eQ-VF
	for grub-devel@gnu.org; Sun, 23 Aug 2009 13:38:47 +0200
Date: Sun, 23 Aug 2009 13:38:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090823113847.GO4130@thorin>
References: <20090818175751.GA8971@thorin>
	<d7ead6de0908181111x4101994bl8b07f65cf8857e4a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908181111x4101994bl8b07f65cf8857e4a@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: pc.mod -> part_msdos.mod (etc)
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
X-List-Received-Date: Sun, 23 Aug 2009 11:38:56 -0000

On Tue, Aug 18, 2009 at 08:11:10PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Tue, Aug 18, 2009 at 7:57 PM, Robert Millan<rmh@aybabtu.com> wrote:
> >
> > Hi,
> >
> > As was discussed in http://www.mail-archive.com/grub-devel@gnu.org/msg06210.html
> > I intend to prefix all partmap modules with "part_" and rename "pc" to
> > "part_msdos".
> >
> > If anyone has an objection, please say it now.
> size paranoia: does it increase core size? By how much?

6 bytes.  I guess we can live with it?  :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


