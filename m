Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ld9q1-000280-8H
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 16:01:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ld9pz-00027e-Gy
	for grub-devel@gnu.org; Fri, 27 Feb 2009 16:01:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ld9px-000277-TH
	for grub-devel@gnu.org; Fri, 27 Feb 2009 16:01:38 -0500
Received: from [199.232.76.173] (port=60246 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ld9px-00026v-Kn
	for grub-devel@gnu.org; Fri, 27 Feb 2009 16:01:37 -0500
Received: from aybabtu.com ([69.60.117.155]:42835)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ld9px-0007xI-3n
	for grub-devel@gnu.org; Fri, 27 Feb 2009 16:01:37 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Ld9ip-0006h3-ON
	for grub-devel@gnu.org; Fri, 27 Feb 2009 21:54:15 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Ld9pu-0008QJ-JP
	for grub-devel@gnu.org; Fri, 27 Feb 2009 22:01:34 +0100
Date: Fri, 27 Feb 2009 22:01:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090227210134.GJ31629@thorin>
References: <5d3bb3090902270315l2e9c960fi2f23b51016832eb8@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5d3bb3090902270315l2e9c960fi2f23b51016832eb8@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] grub-setup, wrong core_path_dev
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
X-List-Received-Date: Fri, 27 Feb 2009 21:01:40 -0000

On Fri, Feb 27, 2009 at 11:15:41AM +0000, Alexandre Bique wrote:
> Hi,
> 
> Here is a patch to fix core_path_dev path, because it should depends on the
> --directory parameters.

Committed, thanks.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


