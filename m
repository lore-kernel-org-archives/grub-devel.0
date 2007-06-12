Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hy66v-0001EV-Vq
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2007 09:08:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hy66u-0001Dt-B6
	for grub-devel@gnu.org; Tue, 12 Jun 2007 09:08:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hy66r-0001Bn-4S
	for grub-devel@gnu.org; Tue, 12 Jun 2007 09:08:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hy66q-0001Bg-Ae
	for grub-devel@gnu.org; Tue, 12 Jun 2007 09:08:32 -0400
Received: from relay.udl.es ([193.144.10.29] helo=relay3.udl.es)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1Hy66p-0006rq-H8
	for grub-devel@gnu.org; Tue, 12 Jun 2007 09:08:31 -0400
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay3.udl.es (8.13.7/8.13.7) with ESMTP id l5CD89mA012957
	for <grub-devel@gnu.org>; Tue, 12 Jun 2007 15:08:15 +0200
Received: from [172.16.51.20] (PL-CAP020.udl.net [172.16.51.20])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id l5CCxgq21527
	for <grub-devel@gnu.org>; Tue, 12 Jun 2007 14:59:42 +0200 (MET DST)
Message-ID: <466E8A36.7000104@raulete.net>
Date: Tue, 12 Jun 2007 13:57:42 +0200
From: adrian15 <adrian15@raulete.net>
User-Agent: Thunderbird 1.5.0.8 (X11/20061107)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(relay3.udl.es [10.69.4.19]);
	Tue, 12 Jun 2007 15:08:16 +0200 (CEST)
X-Virus-Scanned: ClamAV 0.88.7/3407/Tue Jun 12 14:01:54 2007 on relay3.udl.es
X-Virus-Status: Clean
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Pager does work from a menu?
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
X-List-Received-Date: Tue, 12 Jun 2007 13:08:36 -0000

This code from: normal/command.c

   /* Enable the pager if the environment pager is set to 1.  */
   if (interactive)
     pager = grub_env_get ("pager");
   else
     pager = 0;
   if (pager && (! grub_strcmp (pager, "1")))
     grub_set_more (1);

Can anyone confirm my suspictions that even the pager variable set to 1
there is NO stop on the screen when running a grub option that has the
cat command inside it with a big file?

I am suspecting because in grub legacy there was the same stupid
behaviour which I fixed of course.

I also do not like the way that pager is run. I mean, putting a getkey
inside the

void
grub_putcode (grub_uint32_t code)

function from: kern/term.c

it seems to me a bit childish although I do not know so far a better
solution.



adrian15



