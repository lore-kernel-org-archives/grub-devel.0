Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GU4qD-0003hu-Uz
	for mharc-grub-devel@gnu.org; Sun, 01 Oct 2006 13:11:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GU4qC-0003hm-8h
	for grub-devel@gnu.org; Sun, 01 Oct 2006 13:11:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GU4q9-0003ha-Uk
	for grub-devel@gnu.org; Sun, 01 Oct 2006 13:10:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GU4q9-0003hX-OW
	for grub-devel@gnu.org; Sun, 01 Oct 2006 13:10:57 -0400
Received: from [66.249.92.173] (helo=ug-out-1314.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GU4vx-0005La-5U
	for grub-devel@gnu.org; Sun, 01 Oct 2006 13:16:57 -0400
Received: by ug-out-1314.google.com with SMTP id 36so469749uga
	for <grub-devel@gnu.org>; Sun, 01 Oct 2006 10:10:56 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=XxoerEkzqwBgJrlY0OZ9W+9ii9bnK/pvXUEowfsDjjgiwWfJAALZYVx5s1MUgcDARZyO3IkrW3+Ybc/av9xuRuhri6xXEMahJkUr0KZrZrRySwR8xF3hUL72Ox9/OuOvTLHxd6fHkZtJuVYL7fDAfHL+swNc5jJOVLe3KQVIyI0=
Received: by 10.67.101.10 with SMTP id d10mr4638762ugm;
	Sun, 01 Oct 2006 10:10:56 -0700 (PDT)
Received: by 10.67.87.7 with HTTP; Sun, 1 Oct 2006 10:10:55 -0700 (PDT)
Message-ID: <537a6f690610011010kc7ee6fdy470917afb0797b08@mail.gmail.com>
Date: Mon, 2 Oct 2006 01:10:55 +0800
From: "Zheng Da" <zhengda1936@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Subject: Can grub be compiled without stage1_5?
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
X-List-Received-Date: Sun, 01 Oct 2006 17:11:00 -0000

Hello.
I'm sorry to post the message to this mailing list. It seems that
there isn't appreciate list to ask my question.
I compiled grub 0.9.3 and grub 0.9.7 with the following instructions confiugre
make
It seems that they were compiled without stage1_5. Because in start, there is
0000100: 00eb fe4c 6f61 6469 6e67 2073 7461 6765  ...Loading stage
0000110: 3200 2e00 0d0a 0047 656f 6d00 5265 6164  2......Geom.Read
I got "start" from the second sector of my disk, it shows me that my
grub is with stage1_5.
0000100: 00eb fe4c 6f61 6469 6e67 2073 7461 6765  ...Loading stage
0000110: 312e 3500 2e00 0d0a 0047 656f 6d00 5265  1.5......Geom.Re
So how to compile stage with stage1_5?

-- 
With regards
Zheng Da


