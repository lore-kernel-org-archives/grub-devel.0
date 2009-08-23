Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfAVJ-00047f-VS
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 06:40:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfAVI-00046Q-4W
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:40:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAVC-00040T-St
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:40:51 -0400
Received: from [199.232.76.173] (port=46940 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAVC-00040J-Ic
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:40:46 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:53328 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfAVC-00031u-26
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:40:46 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfAV7-0007JO-SI
	for grub-devel@gnu.org; Sun, 23 Aug 2009 12:40:43 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfAUx-0001Xf-Sx
	for grub-devel@gnu.org; Sun, 23 Aug 2009 12:40:31 +0200
Date: Sun, 23 Aug 2009 12:40:31 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090823104031.GF4130@thorin>
References: <d7ead6de0908141353j1f8b394axd9c7c14b9272977c@mail.gmail.com>
	<1250287249.8137.65.camel@mj>
	<d7ead6de0908190305o39906fbo3ac31665d050ca75@mail.gmail.com>
	<1250806584.2668.61.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1250806584.2668.61.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Split big and little endian BeFS and AtheFS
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
X-List-Received-Date: Sun, 23 Aug 2009 10:40:52 -0000

On Thu, Aug 20, 2009 at 06:16:24PM -0400, Pavel Roskin wrote:
> I don't think we should rename "byte_order" to "unused".  Just because
> we doesn't use it now to determine the endianess,

Shouldn't we be checking for it?  (and error out if mismatch).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


