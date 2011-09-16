Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R4R04-0006bk-QN
	for mharc-grub-devel@gnu.org; Fri, 16 Sep 2011 01:30:08 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47945)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dspjm1@gmail.com>) id 1R4R02-0006ar-VN
	for grub-devel@gnu.org; Fri, 16 Sep 2011 01:30:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dspjm1@gmail.com>) id 1R4R01-0004hd-Qv
	for grub-devel@gnu.org; Fri, 16 Sep 2011 01:30:06 -0400
Received: from mail-qy0-f176.google.com ([209.85.216.176]:35376)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dspjm1@gmail.com>) id 1R4R01-0004gF-M5
	for grub-devel@gnu.org; Fri, 16 Sep 2011 01:30:05 -0400
Received: by qyk36 with SMTP id 36so4060678qyk.0
	for <grub-devel@gnu.org>; Thu, 15 Sep 2011 22:30:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=O0i/95yLvyU3Kb9wjahgnmIi3lf4dLyYcYPUhj6dQ10=;
	b=wd62GiH/XJCcjRO33dZxQIobti9+ZHtH+wiY95JjR1Ug9neROa6208OAs9oMB8Q3Qe
	3hS2ZmZXGuV41HgsH2HOhm6XPaA0j9D45WlLJdBMS3IUhn83wu56N2tmF+mqFKF6eK3h
	kPboE2gjR0Su/EdcSXmmI039TP9jiG52nlojU=
MIME-Version: 1.0
Received: by 10.229.242.7 with SMTP id lg7mr1682512qcb.28.1316151004358; Thu,
	15 Sep 2011 22:30:04 -0700 (PDT)
Received: by 10.229.187.138 with HTTP; Thu, 15 Sep 2011 22:30:04 -0700 (PDT)
Date: Fri, 16 Sep 2011 13:30:04 +0800
Message-ID: <CAAgJb5tReWv_Le4KTcNUKVvKz5suRj57CUeCtNsXh-igAyWjLw@mail.gmail.com>
Subject: What is hook()
From: Jimmy Pan <dspjm1@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=00163628500415e90c04ad08496f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.176
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 16 Sep 2011 05:30:07 -0000

--00163628500415e90c04ad08496f
Content-Type: text/plain; charset=ISO-8859-1

newbie here.
Can any body explain what is the hook() here?
A function? well, why there is an auto ahead int?
why can it be invoked by grub_module_iterate (hook);
Thanks in advance.


grub_load_modules (void)
{
  auto int hook (struct grub_module_header *);
  int hook (struct grub_module_header *header)
    {
      /* Not an ELF module, skip.  */
      if (header->type != OBJ_TYPE_ELF)
        return 0;

      if (! grub_dl_load_core ((char *) header + sizeof (struct
grub_module_header),
                               (header->size - sizeof (struct
grub_module_header))))
        grub_fatal ("%s", grub_errmsg);

      if (grub_errno)
        grub_print_error ();

      return 0;
    }

  grub_module_iterate (hook);
}

--00163628500415e90c04ad08496f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

newbie here.<br>Can any body explain what is the hook() here?<br>A function=
? well, why there is an auto ahead int?<br>why can it be invoked by  grub_m=
odule_iterate (hook);<br>Thanks in advance.<br><br><br>grub_load_modules (v=
oid)<br>
{<br>=A0 auto int hook (struct grub_module_header *);<br>=A0 int hook (stru=
ct grub_module_header *header)<br>=A0=A0=A0 {<br>=A0=A0=A0=A0=A0 /* Not an =
ELF module, skip.=A0 */<br>=A0=A0=A0=A0=A0 if (header-&gt;type !=3D OBJ_TYP=
E_ELF)<br>=A0=A0=A0=A0=A0=A0=A0 return 0;<br>
<br>=A0=A0=A0=A0=A0 if (! grub_dl_load_core ((char *) header + sizeof (stru=
ct grub_module_header),<br>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 (header-&gt;size - sizeof (struc=
t grub_module_header))))<br>=A0=A0=A0=A0=A0=A0=A0 grub_fatal (&quot;%s&quot=
;, grub_errmsg);<br>
<br>=A0=A0=A0=A0=A0 if (grub_errno)<br>=A0=A0=A0=A0=A0=A0=A0 grub_print_err=
or ();<br><br>=A0=A0=A0=A0=A0 return 0;<br>=A0=A0=A0 }<br><br>=A0 grub_modu=
le_iterate (hook);<br>}<br><br>

--00163628500415e90c04ad08496f--

