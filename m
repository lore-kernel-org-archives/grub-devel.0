Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q2feK-00028e-4i
	for mharc-grub-devel@gnu.org; Thu, 24 Mar 2011 04:12:08 -0400
Received: from [140.186.70.92] (port=50119 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q2feH-00027V-3b
	for grub-devel@gnu.org; Thu, 24 Mar 2011 04:12:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <minskey_guo@hotmail.com>) id 1Q2feG-0001vi-2H
	for grub-devel@gnu.org; Thu, 24 Mar 2011 04:12:05 -0400
Received: from bay0-omc3-s5.bay0.hotmail.com ([65.54.190.143]:17132)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <minskey_guo@hotmail.com>) id 1Q2feF-0001vW-Ov
	for grub-devel@gnu.org; Thu, 24 Mar 2011 04:12:04 -0400
Received: from BAY135-W15 ([65.54.190.189]) by bay0-omc3-s5.bay0.hotmail.com
	with Microsoft SMTPSVC(6.0.3790.4675); 
	Thu, 24 Mar 2011 01:12:02 -0700
Message-ID: <BAY135-W15FA362E1DBC2C412B46F483B60@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_49666899-979f-4b6f-b52f-2b94b48b1410_"
X-Originating-IP: [134.134.139.70]
From: GuoMinskey <minskey_guo@hotmail.com>
To: <grub-devel@gnu.org>
Date: Thu, 24 Mar 2011 08:12:02 +0000
Importance: Normal
MIME-Version: 1.0
X-OriginalArrivalTime: 24 Mar 2011 08:12:02.0079 (UTC)
	FILETIME=[279C02F0:01CBE9FB]
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
X-Received-From: 65.54.190.143
Subject: question about adding a field into linux boot header
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Mar 2011 08:12:06 -0000

--_49666899-979f-4b6f-b52f-2b94b48b1410_
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: 8bit




I want to use setup_data fields of linux boot header,  but grub doesn'tsupport it. So,  I cone latest grub repo (1.99) and modify grub code asfollows:

1.  in include/grub/i386/linux.h,  
 struct linux_kernel_header {@@ -130,6 +144,8 @@   grub_uint16_t pad1;			        /* Unused */   grub_uint32_t cmd_line_ptr;		/* Points to the kernel command line */   grub_uint32_t initrd_addr_max;        /* Highest address for initrd */+  grub_uint32_t pad2[8];+  grub_uint64_t new_field;    <--------------  aligned to the offset : 0x250 as linux } __attribute__ ((packed));

2.  grub-core/loader/i386/linux.c
     I add a command by following "initrd", but simply as follows:
       static grub_err_t           grub_cmd_test(cmd, argc, argv[])      {                 grub_printf("entering my test command\n");
                 ...   //ensure kernel is loaded                  struct linux_kernel_header *lh = (struct linux_kernel_header *) real_mode_mem;                   lh->new_field  = 0x34FFFFFF;      }      when I boot GRUB with my command,  GRUB panic in relocator. I print the kernelheader, seems the header is there ( I mean real_mode_mem).   If I removed the line"lh->new_field = 0x34FFFFFF",  GRUB can work.  
Did I miss something if I want pass this field into linux kernel ?

thanks,-minskey 
     		 	   		  
--_49666899-979f-4b6f-b52f-2b94b48b1410_
Content-Type: text/html; charset="gb2312"
Content-Transfer-Encoding: 8bit

<html>
<head>
<style><!--
.hmmessage P
{
margin:0px;
padding:0px
}
body.hmmessage
{
font-size: 10pt;
font-family:Î¢ÈíÑÅºÚ
}
--></style>
</head>
<body class='hmmessage'>
<div style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2"><br></font></div><div style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2"><br></font></div><div style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2">I want to use setup_data fields of linux boot header, &nbsp;but grub doesn't</font></div><div style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2">support&nbsp;it. So, &nbsp;I cone latest grub repo (1.99)&nbsp;and modify grub code as</font></div><div style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2">follows:</font></div><div style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2"><br></font></div><div style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2"><br></font></div><div style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2">1. &nbsp;in include/grub/i386/linux.h, &nbsp;</font></div><div style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2"><br></font></div><div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;struct linux_kernel_header</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;{</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">@@ -130,6 +144,8 @@</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; grub_uint16_t pad1;<span class="Apple-tab-span" style="white-space:pre">			</span>&nbsp;&nbsp; &nbsp; &nbsp; &nbsp;/* Unused */</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; grub_uint32_t cmd_line_ptr;<span class="Apple-tab-span" style="white-space:pre">		</span>/* Points to the kernel command line */</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; grub_uint32_t initrd_addr_max; &nbsp; &nbsp; &nbsp; &nbsp;/* Highest address for initrd */</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">+ &nbsp;grub_uint32_t pad2[8];</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">+ &nbsp;grub_uint64_t new_field; &nbsp; &nbsp;&lt;-------------- &nbsp;aligned to the offset : 0x250 as linux</font></div><meta http-equiv="content-type" content="text/html; charset=utf-8"><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;} __attribute__ ((packed));</font></div></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2"><br></font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2"><br></font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">2. &nbsp;grub-core/loader/i386/linux.c</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2"><br></font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp; I add a command by following "initrd", but simply as follows:</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2"><br></font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp; &nbsp; static grub_err_t</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; grub_cmd_test(cmd, argc, argv[])</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp; &nbsp;{</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; grub_printf("entering my test command\n");</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2"><br></font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; ... &nbsp; //ensure kernel is loaded</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; struct linux_kernel_header *lh = (struct linux_kernel_header *) real_mode_mem; &nbsp;</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; lh-&gt;new_field &nbsp;= 0x34FFFFFF;</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp; &nbsp;}</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp;</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;when I boot GRUB with my command, &nbsp;GRUB panic in relocator. I print the kernel</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">header, seems the header is there ( I mean real_mode_mem). &nbsp; If I removed the line</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">"lh-&gt;new_field = 0x34FFFFFF", &nbsp;GRUB can work. &nbsp;</font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2"><br></font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">Did I miss something if I want pass this field into linux kernel ?</font></div><div><span class="Apple-style-span" style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2"><br></font></span></div><div><span class="Apple-style-span" style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2"><br></font></span></div><div><font class="Apple-style-span" size="2"><span class="Apple-style-span" style="font-family: Î¢ÈíÑÅºÚ; "></span><span class="Apple-style-span" style="font-family: Î¢ÈíÑÅºÚ; ">thanks,</span></font></div><div><span class="Apple-style-span" style="font-family: Î¢ÈíÑÅºÚ; "><font class="Apple-style-span" size="2">-minskey&nbsp;</font></span></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2"><br></font></div><div><font class="Apple-style-span" face="Î¢ÈíÑÅºÚ" size="2">&nbsp;&nbsp; &nbsp;</font></div> 		 	   		  </body>
</html>
--_49666899-979f-4b6f-b52f-2b94b48b1410_--

