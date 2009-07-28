Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVuGE-0007nC-F7
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:31:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVuGC-0007lk-0U
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:31:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVuG7-0007ky-CM
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:30:59 -0400
Received: from [199.232.76.173] (port=49491 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVuG7-0007kv-6R
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:30:55 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:49471 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MVuG6-0002XM-L6
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:30:54 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MVtn7-0001DX-Bj
	for grub-devel@gnu.org; Tue, 28 Jul 2009 21:00:57 +0000
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MVqYL-00005a-Rz
	for grub-devel@gnu.org; Tue, 28 Jul 2009 19:33:29 +0200
Date: Tue, 28 Jul 2009 19:33:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090728173329.GB32726@thorin>
References: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
	<20090718184255.GG8867@thorin>
	<d7ead6de0907181200i4f802544g75a061a6bfc9587e@mail.gmail.com>
	<20090718192211.GN8867@thorin>
	<d7ead6de0907181428t5a73e6c2w9317f29c864bf746@mail.gmail.com>
	<20090722172258.GD8706@thorin>
	<d7ead6de0907260654t6579cc18se4c4582ccd169041@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0907260654t6579cc18se4c4582ccd169041@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fix when installing on pationless but partionable medium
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
X-List-Received-Date: Tue, 28 Jul 2009 21:31:00 -0000

On Sun, Jul 26, 2009 at 03:54:41PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> +      for (i = 0; i < 4; i++)
> +	if (mbr.entries[i].flag & 0x7f)
> +	  break;
> +
> +      if (i != 4)
> +	return grub_error (GRUB_ERR_BAD_PART_TABLE, "bad boot flag");

Why not just return directly?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


