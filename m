Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBzZD-0005ZU-AR
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 18:40:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBzZB-0005Yn-5i
	for grub-devel@gnu.org; Sat, 21 Nov 2009 18:40:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBzZ6-0005YC-MS
	for grub-devel@gnu.org; Sat, 21 Nov 2009 18:40:32 -0500
Received: from [199.232.76.173] (port=52622 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBzZ6-0005Y9-Js
	for grub-devel@gnu.org; Sat, 21 Nov 2009 18:40:28 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:41726 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NBzZ5-000612-Va
	for grub-devel@gnu.org; Sat, 21 Nov 2009 18:40:28 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NBzZ4-0002ap-3X
	for grub-devel@gnu.org; Sun, 22 Nov 2009 00:40:26 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NBzZ3-0007rT-7O
	for grub-devel@gnu.org; Sun, 22 Nov 2009 00:40:25 +0100
Date: Sun, 22 Nov 2009 00:40:25 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091121234025.GA30211@thorin>
References: <20091121212712.GA25254@pina.cat> <20091121220054.GA29354@thorin>
	<20091121221410.GA26442@pina.cat>
	<20091121230904.GA29740@thorin> <4B08754B.5000108@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B08754B.5000108@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: merging of gettext branch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 21 Nov 2009 23:40:33 -0000

On Sun, Nov 22, 2009 at 12:18:35AM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> If it doesn't hurt to support them, then we should.
> BTW it's
>   file = grub_gzfile_open (argv[0], 1);
> actually. But what with seeking in .gz ? Is it efficient?

Let's enable it in the code, but not make the user scripts use it
untill someone has time to verify efficiency.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


