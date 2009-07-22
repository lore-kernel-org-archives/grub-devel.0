Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfh7-0003Hr-7O
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:33:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfh6-0003GK-5x
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:33:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfh1-00034V-Gc
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:33:31 -0400
Received: from [199.232.76.173] (port=35330 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfh1-00034J-8o
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:33:27 -0400
Received: from aybabtu.com ([69.60.117.155]:39048)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MTfh0-0001J8-Se
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:33:27 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTebE-00079I-FT
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:23:24 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTfgy-0002LE-AI
	for grub-devel@gnu.org; Wed, 22 Jul 2009 19:33:24 +0200
Date: Wed, 22 Jul 2009 19:33:24 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090722173324.GH8706@thorin>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<20090718191114.GK8867@thorin>
	<ca0f59980907181243r6fec6becl8042851e0c88f3b3@mail.gmail.com>
	<d7ead6de0907181259h3ef5436ala23e12110dccbfc7@mail.gmail.com>
	<20090718200529.GC14330@thorin>
	<ca0f59980907190241j5e123256x8634c020ddd93e00@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980907190241j5e123256x8634c020ddd93e00@mail.gmail.com>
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
X-List-Received-Date: Wed, 22 Jul 2009 17:33:32 -0000

On Sun, Jul 19, 2009 at 05:41:04PM +0800, Bean wrote:
> +      if (is_raid)
> +	printf ("raid mdraid");
> +
> +      if (is_lvm)
> +	printf ((is_raid) ? " lvm" : "lvm");

Is there a better way to handle this?  Perhaps we could make the list
newline separated instead of space separated and avoid the problem
altogether.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


