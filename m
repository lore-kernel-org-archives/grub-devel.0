Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH3gx-0001kw-8v
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 15:56:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH3gv-0001hj-0X
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:56:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH3gt-0001fe-32
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:56:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH3gs-0001fX-PJ
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:56:22 -0500
Received: from wa-out-1112.google.com ([209.85.146.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1JH3gs-0002Rm-Cv
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:56:22 -0500
Received: by wa-out-1112.google.com with SMTP id k34so3939628wah.10
	for <grub-devel@gnu.org>; Mon, 21 Jan 2008 12:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=wqvamxKYSA/gxDtX4jrdcj9T5XTURvWm6JVTEkqTQxY=;
	b=RIJ9fDQbXB63S83QMiDegPE4JRIfwrfhIVLxQ2kSVjw3NmFjxZBeHnYsyVHkVUesgAJ5rXr/b1Jx5ACP6m2tVKC/K3LGi3nQ9LNmYSFsRyR/XAvb1PuP+2mzKe9v0OkgtbKcy1sDmNwx9XDYo6rq1p6klU9oxe6uQQ5JM6yg0qg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=Bi1vNPo4qEfug9zK+JhixSTmiTHe3OPilSM5Bf8C6jCeQh4tUsTOhAwJKw+uh2dq0M805wkuJ3a514GShpSx5OkFgqhwWTKB5adDOnkuxux57/yiHLQqDZF6mEKyFdDm28aB9IfdiHHCIz1FBCnaiRwouUpn8L6RcNQM1BGRkhY=
Received: by 10.114.39.16 with SMTP id m16mr3580009wam.146.1200948976379;
	Mon, 21 Jan 2008 12:56:16 -0800 (PST)
Received: by 10.114.254.10 with HTTP; Mon, 21 Jan 2008 12:56:16 -0800 (PST)
Message-ID: <94a0ccbc0801211256u2b4a6950wd33cb0aef1120a3d@mail.gmail.com>
Date: Mon, 21 Jan 2008 20:56:16 +0000
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_20861_7507296.1200948976373"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: grub-mkimage: big core.img creating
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
X-List-Received-Date: Mon, 21 Jan 2008 20:56:25 -0000

------=_Part_20861_7507296.1200948976373
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!
I wanna create full core.img without any additional *.mod dependencies.
I do it with:
grub-mkimage -o image [BIG MODULES LIST]
All is OK

But when i load grub2 i get something like
"modules dir not initialized"
or
"[some module function] not found"

Should i enum modules in [BIG MODULES LIST] in any special order? It seems
that module try to import function from non-linked module.
Thanks

------=_Part_20861_7507296.1200948976373
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!<br>I wanna create full core.img without any additional *.mod dependencies.<br>I do it with:<br>grub-mkimage -o image [BIG MODULES LIST]<br>All is OK<br><br>But when i load grub2 i get something like<br>&quot;modules dir not initialized&quot;
<br>or<br>&quot;[some module function] not found&quot;<br><br>Should i enum modules in [BIG MODULES LIST] in any special order? It seems that module try to import function from non-linked module.<br>Thanks<br>

------=_Part_20861_7507296.1200948976373--


