Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gthar-0003ZB-Ij
	for mharc-grub-devel@gnu.org; Mon, 11 Dec 2006 04:37:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gthaq-0003Ys-A2
	for grub-devel@gnu.org; Mon, 11 Dec 2006 04:37:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gthan-0003Y0-9l
	for grub-devel@gnu.org; Mon, 11 Dec 2006 04:37:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gthan-0003Xx-4W
	for grub-devel@gnu.org; Mon, 11 Dec 2006 04:37:01 -0500
Received: from [193.144.10.29] (helo=relay1.udl.es)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1Gtham-00015S-Rz
	for grub-devel@gnu.org; Mon, 11 Dec 2006 04:37:01 -0500
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay1.udl.es (8.13.7/8.13.7) with ESMTP id kBB9aPjZ011300
	for <grub-devel@gnu.org>; Mon, 11 Dec 2006 10:36:31 +0100
Received: from [172.16.0.56] (Aulari056 [172.16.0.56])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id kBB9MUq18875
	for <grub-devel@gnu.org>; Mon, 11 Dec 2006 10:22:39 +0100 (MET)
Message-ID: <457CEB69.1040903@raulete.net>
Date: Mon, 11 Dec 2006 06:23:53 +0100
From: adrian15 <adrian15@raulete.net>
User-Agent: Thunderbird 1.5.0.4 (X11/20060614)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-1.6
	(relay1.udl.es [10.69.4.19]); Mon, 11 Dec 2006 10:36:31 +0100 (CET)
Subject: for statements allowed outside menuentries?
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
X-List-Received-Date: Mon, 11 Dec 2006 09:37:04 -0000

This is a question for Marco Gerards I suppose.

I was asking myself if in grub2 code I was allowed to do:

for (part in partitions) {

   menuentry($part) {
		whatever($part.grub_string);
	}

}

or if it was all restricted to for inside menuentries like:

   menuentry() {
		for (hd in harddisks) {
		whatever hd
		}
	}

adrian15


