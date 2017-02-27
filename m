Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciN19-0006FP-JI
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2017 10:15:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50522)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1ciN17-0006DV-M1
	for grub-devel@gnu.org; Mon, 27 Feb 2017 10:15:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1ciN11-0006AJ-Ky
	for grub-devel@gnu.org; Mon, 27 Feb 2017 10:15:13 -0500
Received: from nm11-vm3.bullet.mail.gq1.yahoo.com ([98.136.218.158]:36858)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_ARCFOUR_SHA1:16) (Exim 4.71)
	(envelope-from <nando4eva@ymail.com>) id 1ciN11-000685-Cb
	for grub-devel@gnu.org; Mon, 27 Feb 2017 10:15:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ymail.com; s=s2048;
	t=1488208504; bh=etx4D9v6EmkXb9yBAqnZ00fQidkCgsE1v57VgcjFyKI=;
	h=Date:From:Reply-To:To:In-Reply-To:References:Subject:From:Subject;
	b=tP05jxj6AY2RowPo0nRhaFi+q6+EyPpIEH5Q0ZIU4OqXjqofXIpJdla40NwyDfOtKU5SGxbR6n+txg0XXkDKS0yu+lPRYAZx6zFN8mIAg+uyZJMPbvr45Sao6FMc+pQ61AJ1/ZII6mrvEtElc9TxgTDnuJSDEXOJb0FDskNhfYIVkuPjQbu3ng/VvTthJcSv33tpjZn+RQkf3+/nEseIXUnQMIW7pkQ1yHod1bQHChEXDk+jgkWC45NIiQAcFCCAaT2rNgDu5ZrL5pzkb6/JRMX4bfhZgG/rSLIMGjmoTIZVikxpPPpEO/dKAivRXVa/Bz/avks6wnKyhomFBpVb5Q==
Received: from [98.137.12.174] by nm11.bullet.mail.gq1.yahoo.com with NNFMP;
	27 Feb 2017 15:15:04 -0000
Received: from [98.137.12.232] by tm13.bullet.mail.gq1.yahoo.com with NNFMP;
	27 Feb 2017 15:15:04 -0000
Received: from [127.0.0.1] by omp1040.mail.gq1.yahoo.com with NNFMP;
	27 Feb 2017 15:15:04 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 437360.66550.bm@omp1040.mail.gq1.yahoo.com
X-YMail-OSG: QdAltOAVM1lGpOLrXIN8WV9jGhY0C_VPtWuBVS7KQO7Y2JSNxz_leVFxJqdgo1o
	JThYkfKP7X6aNc93q6BJZhjjMlsiQvT5i.ix4QtA2n77A_XMrUOrRRpBTGRN6Ow8hEatvatJssoC
	ax0Up14gRWh4ZcLM2wt8doUSL3WEWFt0RtFP_XzPkSewIPQHeptQOctG_LDaxql4LRxuUthLRd30
	rFsjDqfPDv00NTJidCFT1DkMAf3YdT_Ai_KzbxFgjCqOCYZBINXUz0l73egY.rORFuz9zr_4mc.v
	6uwXBR9VOpEJWJEgCs1cDOkxxMyUVK2TV8nArpHMeduRfWHzHzUBr9lGYQ3zcpYXJY7z2O7v9rQL
	lqHCb4f9Dc5k.yr1gKO5cFMg4L_NiSDp0ppTd.ieLLvERYIz99nPjNs6ePQy5cVfFUtGXatrtJqQ
	by00ZAc2.BNGOUAkaLDcPnGQpn_QrFFmdBAzTry75ynvbvU5az01LMKMBGhqBkNHbD0uRfQZgPLI
	7Jl89N76g2pq0mdmcYHjY0Zx6a81QfAQ0qQeNsZXlp9zm6Y9fgoTTdkEaYxGGs0odJrPt6yLTADJ
	85g--
Received: from jws300026.mail.gq1.yahoo.com by
	sendmailws146.mail.gq1.yahoo.com;
	Mon, 27 Feb 2017 15:13:24 +0000; 1488208404.490
Date: Mon, 27 Feb 2017 15:13:13 +0000 (UTC)
From: Nando Eva <nando4eva@ymail.com>
Reply-To: Nando Eva <nando4eva@ymail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Message-ID: <144480689.2460565.1488208393781@mail.yahoo.com>
In-Reply-To: <229125734.2281203.1488194973248@mail.yahoo.com>
References: <1736729449.4676062.1487865639993.ref@mail.yahoo.com>
	<1736729449.4676062.1487865639993@mail.yahoo.com>
	<229125734.2281203.1488194973248@mail.yahoo.com>
Subject: Re: Loading DSDT table using 'acpi' or some memory write command?
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_2460564_113552155.1488208393780"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 98.136.218.158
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
X-List-Received-Date: Mon, 27 Feb 2017 15:15:15 -0000

------=_Part_2460564_113552155.1488208393780
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Andrei Borzenkov wrote:
>> That's more or less what grub tries to do. We cannot really overwrite
>> ACPI tables because they may be located in read-only memory, but it
>> attempts to create EBDA and place new RSDP there and update EBDA
>> address as well as update RSDP pointer in EFI system table. I would
>> suggest trying to load something else (like Linux) and check whether
>> it sees new or old table.

This user had 'acpi' also fail to replace the FACS ACPI table on Linux:
https://bbs.archlinux.org/viewtopic.php?id=190258 

The DSDT I require is for Win10. Win10 has a registry override method to replace a DSDT but requires test signing mode to do it, along with some app restrictions/incompatibilities. 

I require a pre-boot DSDT override method to overcome Win10 test signing mode AND have my required DSDT table loaded. Just need an in-memory DSDT subsitution tool to do it.  

I have been able to accomplish this using MBR boot because the tools exist. For the more popular UEFI,I have yet to find a load-file-into-memory-location tool to make it possible. Only things are the multiboot file encapsulation, hexedit and write_dword. All not the right fit. 

Any chance the grub-devel team can help out here with either a load-file-to-memory-location module/tool (where I need to find the address) or specifically one that does a in-memory DSDT override by overwriting the existing table? Of course, ppl with read-only memory can't use it just like I imagine would be the case with the current 'acpi' method. 

Thank you,
Nando

------=_Part_2460564_113552155.1488208393780
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div style=3D"color:#000; background-color:#fff; f=
ont-family:verdana, helvetica, sans-serif;font-size:13px"><pre id=3D"yui_3_=
16_0_1_1488207280885_12820">Andrei Borzenkov wrote:<br>&gt;&gt; That's more=
 or less what grub tries to do. We cannot really overwrite
&gt;&gt; ACPI tables because they may be located in read-only memory, but i=
t
&gt;&gt; attempts to create EBDA and place new RSDP there and update EBDA
&gt;&gt; address as well as update RSDP pointer in EFI system table. I woul=
d
&gt;&gt; suggest trying to load something else (like Linux) and check wheth=
er
&gt;&gt; it sees new or old table.<br><br>This user had 'acpi' also fail to=
 replace the FACS ACPI table on Linux:<br><a href=3D"https://bbs.archlinux.=
org/viewtopic.php?id=3D190258" id=3D"yui_3_16_0_1_1488207280885_21584">http=
s://bbs.archlinux.org/viewtopic.php?id=3D190258</a> <br><br>The DSDT I requ=
ire is for Win10. Win10 has a registry override method to replace a DSDT bu=
t requires test signing mode to do it, along with some app restrictions/inc=
ompatibilities. <br><br>I require a pre-boot DSDT override method to overco=
me Win10 test signing mode AND have my required DSDT table loaded. Just nee=
d an in-memory DSDT subsitution tool to do it.  <br><br>I have been able to=
 accomplish this using MBR boot because the tools exist. For the more popul=
ar UEFI,I have yet to find a load-file-into-memory-location tool to make it=
 possible. Only things are the multiboot file encapsulation, hexedit and wr=
ite_dword. All not the right fit. <br><br>Any chance the grub-devel team ca=
n help out here with either a load-file-to-memory-location module/tool (whe=
re I need to find the address) or specifically one that does a in-memory DS=
DT override by overwriting the existing table? Of course, ppl with read-onl=
y memory can't use it just like I imagine would be the case with the curren=
t 'acpi' method. <br><br>Thank you,<br>Nando<br></pre></div></body></html>
------=_Part_2460564_113552155.1488208393780--

