Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EcqEh-0002Fq-14
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2005 15:19:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EcqEe-0002F0-Ve
	for grub-devel@gnu.org; Thu, 17 Nov 2005 15:19:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EcqEd-0002Dk-4a
	for grub-devel@gnu.org; Thu, 17 Nov 2005 15:19:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1EcqEb-0002Cv-3X; Thu, 17 Nov 2005 15:19:53 -0500
Received: from [200.255.27.130] (helo=mail1.click21.com.br)
	by monty-python.gnu.org with esmtp (Exim 4.34)
	id 1EcqEb-00049c-1L; Thu, 17 Nov 2005 15:19:53 -0500
Received: by mail1.click21.com.br (Postfix, from userid 501)
	id 2CB002EC6BC; Thu, 17 Nov 2005 18:19:52 -0200 (EDT)
Received: from localhost (webmail6-priv.click21.com.br [200.255.40.200])
	by mail1.click21.com.br (Postfix) with ESMTP id E539C2EC057;
	Thu, 17 Nov 2005 18:19:51 -0200 (EDT)
Received: from previ29e.previ.com.br (previ29e.previ.com.br [200.222.51.246]) 
	by webmail6.click21.com.br (IMP) with HTTP 
	for <alexandre_b_g@click21.com.br@webmail6-priv.click21.com.br>;
	Thu, 17 Nov 2005 18:19:55 -0200
Message-ID: <1132258795.437ce5ebc840c@webmail6.click21.com.br>
Date: Thu, 17 Nov 2005 18:19:55 -0200
From: Alexandre Borges <alexandre_b_g@click21.com.br>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.4
X-Originating-IP: 200.222.51.246
Content-Transfer-Encoding: quoted-printable
Subject: GRUB && DEFRAG (HELP) IT IS NOT SPAM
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
X-List-Received-Date: Thu, 17 Nov 2005 20:19:57 -0000

Hi there,
My name's Alexandre Borges from Rio de Janeiro (Brazil).
I'm working in a defrag for linux/ext2.
Could you say me a easy way to identify which files I must to preserve wh=
en
defragging?
Currently I've adopted the follow strategy: I preserve each file on /boot
(recusive)
directory.
It has worked at Red Hat 7 and Mandrake 10 with LILO, but I don't know ab=
out
GRUB.
My main care is GRUB needs for some file that it isn't in /boot
Do you have any code to identify such files(inodes or even sectors) if
necessary?
How can I be make sure that grub has been instaled?

Could you help me?

Thanks,
Alexandre


_________________________________________________________________________=
__________
Promo=E7=E3o Mergulhou Ganhou!
Navegue 30 horas e ganhe R$10,00 para gastar com o que quiser no Submarin=
o.
Cadastre-se aqui. www.click21.com.br/mergulhouganhou/



