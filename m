Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mlp39-0005yL-Gy
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 15:11:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mlp37-0005xj-Rx
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:11:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mlp33-0005ru-9h
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:11:17 -0400
Received: from [199.232.76.173] (port=50083 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mlp33-0005rr-2z
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:11:13 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:60153 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mlp32-0000uS-KV
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:11:12 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mlp2o-0006zc-Fj
	for grub-devel@gnu.org; Thu, 10 Sep 2009 21:10:58 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mlp2n-0004vo-UJ
	for grub-devel@gnu.org; Thu, 10 Sep 2009 21:10:57 +0200
Date: Thu, 10 Sep 2009 21:10:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090910191057.GC18736@thorin>
References: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
	<a5d587fb0909080114s3f914652va09dfec47df50101@mail.gmail.com>
	<ca0f59980909080414y7b8fc815i6ad8a685af839af7@mail.gmail.com>
	<ca0f59980909080737y862a847w229e1385df3f914f@mail.gmail.com>
	<a5d587fb0909090353h5c2d059h42e66ab1efc0e86a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a5d587fb0909090353h5c2d059h42e66ab1efc0e86a@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: About menu interface discussion...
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
X-List-Received-Date: Thu, 10 Sep 2009 19:11:18 -0000


I'd just like to mention that this isn't really good timing for such
discussion, and in fact I'm not following it.  I'm focused on the
1.97 release at this time.

This doesn't mean there's a problem with discussing a menu overhaul,
but if you do, keep in mind my lack of participation doesn't imply
implicit approval.

When the time is right, I'll be glad to talk about proposals like
this one.  In the meantime, my attention will be directed at things
like:

  - grub_vbe_bios_getset_dac_palette_width() regression (memory corruption
    bug).

  - Bugs in filesystems with 64-bit offsets.

which is what our downstream distributors are concerned with.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


