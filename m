Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hBfNh-0007A7-RR
	for mharc-grub-devel@gnu.org; Wed, 03 Apr 2019 08:52:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55394)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mailist1go@gmail.com>) id 1hBcBC-0005tm-7e
	for grub-devel@gnu.org; Wed, 03 Apr 2019 05:27:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mailist1go@gmail.com>) id 1hBcBB-00070h-9X
	for grub-devel@gnu.org; Wed, 03 Apr 2019 05:27:34 -0400
Received: from mail-lj1-x244.google.com ([2a00:1450:4864:20::244]:34885)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <mailist1go@gmail.com>)
	id 1hBcBA-0006wV-U1
	for grub-devel@gnu.org; Wed, 03 Apr 2019 05:27:33 -0400
Received: by mail-lj1-x244.google.com with SMTP id t4so14224292ljc.2
	for <grub-devel@gnu.org>; Wed, 03 Apr 2019 02:27:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to:cc;
	bh=ZFF/sgb956jriUi2YmUvmy1eEMzYI/qTlQiJ1KVghiI=;
	b=ucxW/vYwgZfwgVPVNf+6ktNovMOOxzjsv7qV6hu7wRpVfvwQeJY5ekZs7QPxZXwqxY
	zZb1ivJS6Ebi6Icgpu7VhFuVUb3aKRrfcF0u/pGRjh9S1Tq/Rf4uH3E+DTf62TqrD05O
	hPGSwNd8m+5b+F2jH99R6z147xcyTF3rdMceWYJ+U+JnFWZXFDrAXs4n3RVSpi52YbI1
	CQPvgQauDDc2KaGBjgHO3m7dKwPA8J/Fqp6TjUXVID2vM8kdTOT3Rp07YbMYNFSUOX/3
	smpLLCVCmeI+TZfVTjPFWi8WCOUr1lBShF869i/qFNvI8LBnd38dce7yygATatFhYS23
	0B2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to:cc;
	bh=ZFF/sgb956jriUi2YmUvmy1eEMzYI/qTlQiJ1KVghiI=;
	b=YYMYJmqqiuGR+9ja1f7sxuBbNBkS419Ux9bQF2CwX+FikMwbgj4Thiu8bVXPxTqtaG
	3WNmu3hbfvY21wFwoIRETYKzARiUc+MMC5pzs7FiPEXJl+B47dvxdRqbsWU3plIHRW8Y
	4yf/SfSVtJ110sEwTFoAteq1xmD1qUoc5arubScXVt2ig2fF+cWiKLQJWHSI/1j8FvMp
	pP/GYfgYWumJVrDsnchFunjwMkkBz2fUMYpNIMorSqkXFEK22+5kOyui/jQd8CmOWCRZ
	nTFlawyyhNUJ3AZ86a4Ani0dWr7XnWUhJs69YwQHwaRZrwqtI9BEsg0NZZXQbx5e/u+V
	909g==
X-Gm-Message-State: APjAAAU3LRPQTxUxqiwNUcVHLyTMDHw1cpN0Rmw9KJpw4NT4C1qVh7Ov
	MkNab196D9h2NtpugwOmZypdax3UgDDjn/B5v44=
X-Google-Smtp-Source: APXvYqyexjUvg0yvVRB+32ZxEWu/ywva1HH1yUMsvWh7JEVsh/s9QijwXP43BVRpFS+Yw26hYLv22MRISbxVSPL+Iw4=
X-Received: by 2002:a2e:9a02:: with SMTP id o2mr2709618lji.179.1554283651270; 
	Wed, 03 Apr 2019 02:27:31 -0700 (PDT)
MIME-Version: 1.0
From: WILLIAM NEW <mailist1go@gmail.com>
Date: Wed, 3 Apr 2019 17:27:18 +0800
Message-ID: <CADnAmiQUv7vcbs2KJ2ZeLph-1uKOeSuh4pt8dT2hQwO+sASy2g@mail.gmail.com>
Subject: Re: [PATCH] Optimization calculation expression of Macro
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::244
X-Mailman-Approved-At: Wed, 03 Apr 2019 08:52:40 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Apr 2019 09:27:35 -0000

Just to remove the common factor: "sizeof (grub_addr_t)"  from the
numerator and denominator of the fractional expression of next var.
Let me explant it:
Shortly:
H: struct grub_module_header ;
B: grub_uint32_t ;
A: grub_addr_t;

Thus, original expression can be expressed as:
var = (H *)((B*)var) + ( offset_exp ))
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++
             (((H*)var)->size + sizeof(A) - 1)    sizeof(A)  |
offset_exp = --------------------------------- * ----------- |
                      sizeof(A)                   sizeof(B)  |
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++

Remove the common factor "sizeof(A)" of fractional offset_exp, we got
the result.
offset_exp_new = ((H*)->size + sizeof(A) - 1) / sizeof(B)
                   = ((struct grub_module_header *) var)->size +
sizeof (grub_addr_t) -1) / sizeof (grub_uint32_t)

so:
var =(H *)(((B*)var) + ( (((H*)var)->size + sizeof(A) - 1) / sizeof(B) ))


Still, the new offset express is meaningfull:
numerator: ((struct grub_module_header *) var)->size + sizeof (grub_addr_t) -1)
          it present the offset value united by byte.
denominator: sizeof (grub_uint32_t)
it's means "struct grub_module_header" alligned by sizeof(grub_uint32_t)

Please feel free to contact me if you need any further information.

