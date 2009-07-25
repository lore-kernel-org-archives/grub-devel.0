Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUjl3-0003L2-Nm
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:06:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUjl1-0003KK-UB
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:06:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUjkx-0003IY-AV
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:05:59 -0400
Received: from [199.232.76.173] (port=43669 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUjkx-0003IS-6b
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:05:55 -0400
Received: from aybabtu.com ([69.60.117.155]:38311)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MUjkw-0000kB-Jy
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:05:54 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUiet-00027Y-9Q
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:55:35 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUjkt-0003DL-VO
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:05:51 +0200
Date: Sat, 25 Jul 2009 18:05:51 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090725160551.GB12326@thorin>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<20090718191114.GK8867@thorin>
	<ca0f59980907181243r6fec6becl8042851e0c88f3b3@mail.gmail.com>
	<d7ead6de0907181259h3ef5436ala23e12110dccbfc7@mail.gmail.com>
	<20090718200529.GC14330@thorin>
	<ca0f59980907190241j5e123256x8634c020ddd93e00@mail.gmail.com>
	<20090722173324.GH8706@thorin>
	<ca0f59980907221158u48a3b4fcsd8e5f520319f13a6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980907221158u48a3b4fcsd8e5f520319f13a6@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Sat, 25 Jul 2009 16:06:00 -0000

On Thu, Jul 23, 2009 at 02:58:50AM +0800, Bean wrote:
> On Thu, Jul 23, 2009 at 1:33 AM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Sun, Jul 19, 2009 at 05:41:04PM +0800, Bean wrote:
> >> +      if (is_raid)
> >> +     printf ("raid mdraid");
> >> +
> >> +      if (is_lvm)
> >> +     printf ((is_raid) ? " lvm" : "lvm");
> >
> > Is there a better way to handle this?  Perhaps we could make the list
> > newline separated instead of space separated and avoid the problem
> > altogether.
> 
> Hi,
> 
> Actually, if we allows an extra space at the end of line, it can be
> written like this:
> 
> if (is_raid)
>      printf ("raid mdraid ");
> 
> if (is_lvm)
>      printf ("lvm ");
> 
> The space is not visible, and ignored by grub-install anyway.

Ok.  I'd prefer a newline, but it can always be changed later on.

Your patch seems fine to me.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


