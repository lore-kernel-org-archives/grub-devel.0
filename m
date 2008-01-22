Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHE56-0004cb-7q
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2008 03:02:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHE54-0004ag-Ji
	for grub-devel@gnu.org; Tue, 22 Jan 2008 03:02:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHE54-0004aB-10
	for grub-devel@gnu.org; Tue, 22 Jan 2008 03:02:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHE53-0004a3-Ug
	for grub-devel@gnu.org; Tue, 22 Jan 2008 03:02:01 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <oleg.strikov@gmail.com>)
	id 1JHE53-0005l5-Dz
	for grub-devel@gnu.org; Tue, 22 Jan 2008 03:02:01 -0500
Received: from wa-out-1112.google.com ([209.85.146.177])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1JHE52-0004jl-BC
	for grub-devel@gnu.org; Tue, 22 Jan 2008 03:02:00 -0500
Received: by wa-out-1112.google.com with SMTP id k34so4225049wah.10
	for <grub-devel@gnu.org>; Tue, 22 Jan 2008 00:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=nP9DH+1qXqTGI4IQVdYnf9zCqX17GwZGHOWpfv26BNA=;
	b=x9MlQALfZnyxCl9XFcxe4KHvb4OFCv6GGj7m9kkb+S7wUJiuh0A6SqgqAmaKXPmnOxWowuz3KtZHaPzBt2OXWgLUQQZRREOkNCvhnxsOJaZWxuhnzi37XvU0UFPYTUIq39290dmv/fMkiPwPJQrF41hrCa0NJfRMGe6NI4Ea9/c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=f97Zu4QBoa/BiX9nMQs8P+9M8v1YmqHXUzETOU45liHPMtfKOVlN/iwOYwAIV0h6qr42rjM52iuZLcU0ZyfxB/j20gmPr/S4wle+2gSyYOT09mcSy+tz/D4Sg1ggwoUZHS5MafU7hk5ZUtZ4GFbsv713jvVuz8k/x2ML9zTsdJM=
Received: by 10.114.198.1 with SMTP id v1mr783968waf.89.1200988916874;
	Tue, 22 Jan 2008 00:01:56 -0800 (PST)
Received: by 10.114.254.10 with HTTP; Tue, 22 Jan 2008 00:01:56 -0800 (PST)
Message-ID: <94a0ccbc0801220001n440c95a0gb6431b1645b96136@mail.gmail.com>
Date: Tue, 22 Jan 2008 08:01:56 +0000
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_23999_31391773.1200988916876"
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: `disk` level IO: how it works?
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
X-List-Received-Date: Tue, 22 Jan 2008 08:02:02 -0000

------=_Part_23999_31391773.1200988916876
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!
I'm trying to look into grub low-level disk IO.
I've started exploration with my own  low-level FS block reader, but it
works too strange:

/* I know that such code is incorrect due to low-level FS operations but i'm
trying to understand some principals of low level IO :) */

file = grub_file_open (FILE);
fs_data = (struct grub_ext2_data *) file->data;
disk = fs_data->disk;

fsize = grub_file_size(file);
block_num = (fsize >> LOG2_BLOCK_SIZE (fs_data));
if (((grub_off_t) block_num << LOG2_BLOCK_SIZE (fs_data)) != fsize)
    block_num++;

log2_blksz = LOG2_EXT2_BLOCK_SIZE (fs_data);

blocks = grub_malloc (sizeof (int) * block_num);

fshelp_node = &fs_data->diropen;

for (i = 0; i < block_num; i++)
  {
    blocks[i] = grub_ext2_read_block_wrapper (fshelp_node, i);
  }

grub_disk_read(fs_data->disk,
  \
           grub_le_to_cpu32 (blocks[i]) << log2_blksz,               \
           0,
                                                                    \
           sizeof (struct my_entry),
         \
           (char *) entry);

grub_ext2_read_block_wrapper its my exported wrapper from ext2.c that calls
original grub_ext2_read_block with the same parameters.

Problem: I have extended partition with two logical (hd0,5) & (hd0,6)
If I place FILE on (hd0,5) (at the begining of my physical disk) - all is OK
If I place FILE on (hd0,6) i get `out of partition` at grub_disk_read.

I run grub2 using qemu and gdb block num seems to be correct (smth like
4500), but i don't pass grub_ext_read_block range check :(

P.S. I'm right that `disk` represents one partition (logical or primary),
not a group?

Thanks!

------=_Part_23999_31391773.1200988916876
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good day!<br>I&#39;m trying to look into grub low-level disk IO.<br>I&#39;ve started exploration with my own&nbsp; low-level FS block reader, but it works too strange:<br><br>/* I know that such code is incorrect due to low-level FS operations but i&#39;m trying to understand some principals of low level IO :) */
<br><br><font size="1">file = grub_file_open (FILE);<br>fs_data = (struct grub_ext2_data *) file-&gt;data;<br>disk = fs_data-&gt;disk;<br><br>fsize = grub_file_size(file);<br>block_num = (fsize &gt;&gt; LOG2_BLOCK_SIZE (fs_data));
<br>if (((grub_off_t) block_num &lt;&lt; LOG2_BLOCK_SIZE (fs_data)) != fsize)<br>&nbsp;&nbsp;&nbsp; block_num++;<br><br>log2_blksz = LOG2_EXT2_BLOCK_SIZE (fs_data);<br><br>blocks = grub_malloc (sizeof (int) * block_num);<br><br>fshelp_node = &amp;fs_data-&gt;diropen;
<br><br>for (i = 0; i &lt; block_num; i++)<br>&nbsp; {<br>&nbsp;&nbsp;&nbsp; blocks[i] = grub_ext2_read_block_wrapper (fshelp_node, i);<br>&nbsp; }<br><br>grub_disk_read(fs_data-&gt;disk,&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; \<br>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; grub_le_to_cpu32 (blocks[i]) &lt;&lt; log2_blksz,&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; \
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0,&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; \<br>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; sizeof (struct my_entry),&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; \<br>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; (char *) entry);
<br><br><font size="2">grub_ext2_read_block_wrapper its my exported wrapper from ext2.c that calls original grub_ext2_read_block with the same parameters.<br><br>Problem: I have extended partition with two logical (hd0,5) &amp; (hd0,6)
<br>If I place FILE on (hd0,5) (at the begining of my physical disk) - all is OK<br>If I place FILE on (hd0,6) i get `out of partition` at grub_disk_read.<br><br>I run grub2 using qemu and gdb block num seems to be correct (smth like 4500), but i don&#39;t pass grub_ext_read_block range check :(
<br><br>P.S. I&#39;m right that `disk` represents one partition (logical or primary), not a group?<br><br>Thanks!<br><br><br><br></font></font>

------=_Part_23999_31391773.1200988916876--


