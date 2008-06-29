Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KD0q9-0004s8-37
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 13:37:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KD0q6-0004qA-TH
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:37:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KD0q4-0004mt-LL
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:37:26 -0400
Received: from [199.232.76.173] (port=54314 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KD0q4-0004jm-DV
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:37:24 -0400
Received: from aybabtu.com ([69.60.117.155]:33766)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KD0q2-0001IX-Hk
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:37:22 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KD0mW-0001hA-AR
	for grub-devel@gnu.org; Sun, 29 Jun 2008 19:33:44 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KD0pV-0000WZ-3h
	for grub-devel@gnu.org; Sun, 29 Jun 2008 19:36:49 +0200
Date: Sun, 29 Jun 2008 19:36:49 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080629173649.GA1982@thorin>
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<20080626141354.GC7511@thorin>
	<ca0f59980806260834v4dc34415r87b93647229f002c@mail.gmail.com>
	<20080629112314.GB2347@thorin>
	<ca0f59980806290443l608efdefq2782f90d316e5daf@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806290443l608efdefq2782f90d316e5daf@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: macbook keyboard workaround (Re: [PATCH] Loading windows in
	macbook)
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
X-List-Received-Date: Sun, 29 Jun 2008 17:37:27 -0000

On Sun, Jun 29, 2008 at 07:43:13PM +0800, Bean wrote:
> >
> > Strange.. does it work for you if you chainload it from GRUB Legacy?
> 
> Hi,
> 
> But grub legacy should have the keyboard issue as well, is there a
> patch for it ?

In the debian version we have this patch:

  http://svn.debian.org/viewsvn/pkg-grub/grub/trunk/debian/patches/intelmac.diff?rev=215&view=log

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


