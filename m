Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mfi3O-0002aR-5C
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 18:30:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mfi3L-0002YI-UE
	for grub-devel@gnu.org; Mon, 24 Aug 2009 18:30:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mfi3H-0002TN-Vi
	for grub-devel@gnu.org; Mon, 24 Aug 2009 18:30:15 -0400
Received: from [199.232.76.173] (port=42416 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mfi3H-0002T4-Ky
	for grub-devel@gnu.org; Mon, 24 Aug 2009 18:30:11 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:37685 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mfi3G-0007gB-O5
	for grub-devel@gnu.org; Mon, 24 Aug 2009 18:30:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mfi3D-0004uh-GU
	for grub-devel@gnu.org; Tue, 25 Aug 2009 00:30:07 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mfi3C-0006Wu-UC
	for grub-devel@gnu.org; Tue, 25 Aug 2009 00:30:06 +0200
Date: Tue, 25 Aug 2009 00:30:06 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090824223006.GA25093@thorin>
References: <ca0f59980908161246l6323fda0v66dcbf824c7cf367@mail.gmail.com>
	<d7ead6de0908241214o232d7330t1cda04c1d3ae3b7b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908241214o232d7330t1cda04c1d3ae3b7b@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Large disk support for XFS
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
X-List-Received-Date: Mon, 24 Aug 2009 22:30:16 -0000

On Mon, Aug 24, 2009 at 09:14:48PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Sun, Aug 16, 2009 at 9:46 PM, Bean<bean123ch@gmail.com> wrote:
> > Hi,
> >
> > This patch fixes a few size limits of xfs fs.
> Ping

Isn't this already in SVN ?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


