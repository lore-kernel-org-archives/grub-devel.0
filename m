Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JY4DZ-0004gr-7r
	for mharc-grub-devel@gnu.org; Sat, 08 Mar 2008 13:56:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JY4DY-0004gG-BT
	for grub-devel@gnu.org; Sat, 08 Mar 2008 13:56:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JY4DU-0004cc-Rh
	for grub-devel@gnu.org; Sat, 08 Mar 2008 13:56:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JY4DU-0004cT-Om
	for grub-devel@gnu.org; Sat, 08 Mar 2008 13:56:20 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JY4DU-0003Eq-I1
	for grub-devel@gnu.org; Sat, 08 Mar 2008 13:56:20 -0500
Received: by py-out-1112.google.com with SMTP id u52so1053777pyb.1
	for <grub-devel@gnu.org>; Sat, 08 Mar 2008 10:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=NWfyHx95XEXDjKfl8gtN0KkOK6rFcnL+ydkbgzq/VE0=;
	b=LdnfzWjaDCnJR62+cfDGpAjh3uSlT/kdq/IOPLZwuJ2h3edvlJaxn4n9UL6D9X0rdSLCtzDGDaA7S4NjcGR1yN8USVDLHw/uUDk6PcXO777I4F5gb58wi2nS+Wjt9b99z7d0p+ZtYm/rhFpQ9fUsUdlhAI2MbSG9LHPHVvQIwvo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=KBwJqh6RdauMBlR5DgY/59ZarJJNiRmyUZYAGQ1Gu94WbUJLk0B+WNBUfWrlbdxuOdiQXmIDfWoO3jSvJusyAOWRLGsHDJZ1DvUR0ZiknHHicvAb+KoLdqNpmRDOTnKSqKKPgJHBF3QVZdr2LBITwk9FA8PFugdfybFluGYoQWg=
Received: by 10.64.249.20 with SMTP id w20mr4837210qbh.24.1205002573271;
	Sat, 08 Mar 2008 10:56:13 -0800 (PST)
Received: by 10.70.16.20 with HTTP; Sat, 8 Mar 2008 10:56:13 -0800 (PST)
Message-ID: <5cc84b460803081056x7d8f0b84id3d438f5a707bb11@mail.gmail.com>
Date: Sat, 8 Mar 2008 18:56:13 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15602_6180713.1205002573256"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: RDB partition tables in AROS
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
X-List-Received-Date: Sat, 08 Mar 2008 18:56:24 -0000

------=_Part_15602_6180713.1205002573256
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Alain wrote ..
>Here is a diff againt our svn repository. We have grub2 version 1.96 here.

Youve been busy =D

>The changes log:
>- recognize RDB partion tables inside MBR, this is needed for AROS to boot
on a PC
>- fix AFFS filesystem for AROS
>- minor bug fix in SFS: count of nodes in extent-btree is written as big
endian on disk
>- fixed gensymlist.sh to let us build with a compiler command having
arguments

The only things that come to mind currently are ..

# The support shouldnt be limited to grub2 compiled on AROS only .. it
should be possible to take grub2 from any linux flavour and so long as the
modules are loaded and the correct grub.cfg entries present, load AROS from
MBR embedded RDB/SFS partitions. (my comment on the #AROS IRC channel about
the ifdef __AROS__'s)

# Some of the code appears to "expect" the correct modules to be loaded
rather than check that they are? not sure how you should do this correctly
but hopefully someone here can point out what needs corrected.

# AFAIK SFS can be in big or little endian so the code should check this
before doing "grub_uint16_t nodescount = grub_be_to_cpu16(tree->nodes);"

..  Does this make sense?

------=_Part_15602_6180713.1205002573256
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>Alain wrote ..</div>
<div>&gt;Here is a diff againt our svn repository. We have grub2 version 1.96 here.<br>&nbsp;</div>
<div>Youve been busy =D</div>
<div><br>&gt;The changes log:<br>&gt;- recognize RDB partion tables inside MBR, this is needed for AROS to boot on a PC<br>&gt;- fix AFFS filesystem for AROS<br>&gt;- minor bug fix in SFS: count of nodes in extent-btree is written as big endian on disk<br>
&gt;- fixed gensymlist.sh to let us build with a compiler command having arguments<br>&nbsp;</div>
<div>The only things that come to mind currently are ..</div>
<div>&nbsp;</div>
<div># The support shouldnt be limited to grub2 compiled on AROS only .. it should be possible to take grub2 from any linux flavour and so long as the modules are loaded and the correct grub.cfg entries present, load AROS from MBR embedded RDB/SFS partitions. (my comment on the #AROS IRC channel about the ifdef __AROS__&#39;s)</div>

<div>&nbsp;</div>
<div># Some of the code appears to &quot;expect&quot; the correct modules to be loaded rather than check that they are? not sure how you should do this correctly but hopefully someone here can point out what needs corrected.</div>

<div>&nbsp;</div>
<div># AFAIK SFS can be in big or little endian so the code should check this before doing &quot;grub_uint16_t nodescount = grub_be_to_cpu16(tree-&gt;nodes);&quot;</div>
<div>&nbsp;</div>
<div>..&nbsp; Does this make&nbsp;sense?</div>
<div>&nbsp;</div>

------=_Part_15602_6180713.1205002573256--


