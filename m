Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIULn-0004q4-Pz
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 16:45:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIULl-0004oS-L8
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:45:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIULg-0004lz-UW
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:45:33 -0500
Received: from [199.232.76.173] (port=36676 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIULg-0004lk-MY
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:45:28 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:34949 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NIULg-0002PC-6L
	for grub-devel@gnu.org; Wed, 09 Dec 2009 16:45:28 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NIULc-0003Ih-S3
	for grub-devel@gnu.org; Wed, 09 Dec 2009 22:45:26 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NIULU-0001wC-Bl
	for grub-devel@gnu.org; Wed, 09 Dec 2009 22:45:16 +0100
Date: Wed, 9 Dec 2009 22:45:16 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091209214516.GE7093@thorin>
References: <20091206131026.GA24598@thorin>
	<20091206.172252.144134315.davem@davemloft.net>
	<20091207140516.GE5895@thorin>
	<20091207.115033.240951842.davem@davemloft.net>
	<20091207202339.GA10277@thorin> <4B1D7267.3080301@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B1D7267.3080301@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Broken common.rmk change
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
X-List-Received-Date: Wed, 09 Dec 2009 21:45:34 -0000

On Mon, Dec 07, 2009 at 10:23:51PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Seth proposed a hinting technique:
> search --fs_uuid ... -s root --hint hd0,1
> then hd0,1 will be checked first and only on failure it will revert to
> scanning

Sounds good.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


