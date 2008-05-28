Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1Ehn-0005Jr-14
	for mharc-grub-devel@gnu.org; Wed, 28 May 2008 02:00:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1Ehk-0005Jm-LT
	for grub-devel@gnu.org; Wed, 28 May 2008 02:00:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1Ehi-0005JT-Gl
	for grub-devel@gnu.org; Wed, 28 May 2008 02:00:08 -0400
Received: from [199.232.76.173] (port=38218 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1Ehi-0005JQ-C1
	for grub-devel@gnu.org; Wed, 28 May 2008 02:00:06 -0400
Received: from an-out-0708.google.com ([209.85.132.241]:19614)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <elhamrastgoo@gmail.com>) id 1K1Ehh-0007OK-UP
	for grub-devel@gnu.org; Wed, 28 May 2008 02:00:06 -0400
Received: by an-out-0708.google.com with SMTP id c38so582400ana.84
	for <grub-devel@gnu.org>; Tue, 27 May 2008 23:00:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=IQjke8qG5TM8JiWY3KC9hZFCZVf2vR5AQ59HCjQNSkY=;
	b=ccB93ItbhiV+B4bYKZg0rQTYHUdiYFEv2GgHxEaWfJtIbApmeJ1+2UzNDla1MNscpb7XG8C7h5el5mN9tkSuGok6ieWPfXB1xQmXec7K81pwsKg68/3b3MY/vw82N5/cnYnjUS4HI0slLXponSQJmf9o3JHr+f+da5BsaXk0jKM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=prbhdx2bVliRn7TnHa+I+XH+NTnPfydlrHEtNkEpQkch7/BOpfAXCUownF+VOEIDicVb2fMf7+ptSHlxC6V713D8sZIrTav58UYluIWLfJZ/UvC5DtEiC8aU5ax3LPQErVcK9vP9pAioXcSg8QVstMjcGwhcLxbQ64Qzcg6N3ZE=
Received: by 10.100.58.19 with SMTP id g19mr3087012ana.44.1211954404199;
	Tue, 27 May 2008 23:00:04 -0700 (PDT)
Received: by 10.100.205.7 with HTTP; Tue, 27 May 2008 23:00:04 -0700 (PDT)
Message-ID: <cbce21fb0805272300i80c4f79j5ad7d3dd67534e30@mail.gmail.com>
Date: Wed, 28 May 2008 10:30:04 +0430
From: E.R <elhamrastgoo@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_18406_26241896.1211954404185"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: grub-install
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
X-List-Received-Date: Wed, 28 May 2008 06:00:09 -0000

------=_Part_18406_26241896.1211954404185
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

hi!
very thnx Pavel Roskin, i do :

mount /dev/sdb1 /mnt/tmp
grub-install --root-directory=/mnt/tmp /dev/sdb
umount  /mnt/tmp

but grub2 don't install in sdb, i have 2 hard, sda & sdb , & my linux is
into sdb. i want to change my grub-0.97  to grub-1.96, i bulid grub-1.96.rpm
and install it with command :

rpm -ivh grub-1.96.rpm

, but it don't work in sdb . so i install grub-1.96.tar.gz in sdb and use :
grub-install /dev/sda , i see this error:

*welcome in grub!
Enterin into rescue mode ...
grub rescue >

*again thnx a lot for your answer

-- 
e.r

------=_Part_18406_26241896.1211954404185
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

hi!<br>very thnx Pavel Roskin, i do : <br><br>
mount /dev/sdb1 /mnt/tmp<br>
grub-install --root-directory=/mnt/tmp /dev/sdb<br>
umount&nbsp; /mnt/tmp<br><br>but grub2 don&#39;t install in sdb, i have 2 hard, sda &amp; sdb , &amp; my linux is into sdb. i want to change my grub-0.97&nbsp; to grub-1.96, i bulid grub-1.96.rpm and install it with command : <br>
<br>rpm -ivh grub-1.96.rpm<br><br>, but it don&#39;t work in sdb . so i install grub-1.96.tar.gz in sdb and use :<br>grub-install /dev/sda , i see this error:<br><br><b>welcome in grub!<br>Enterin into rescue mode ...<br>
grub rescue &gt;<br><br></b>again thnx a lot for your answer<br clear="all"><br>-- <br>e.r

------=_Part_18406_26241896.1211954404185--


