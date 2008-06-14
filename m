Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7aV4-00044R-L7
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 14:29:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7aV2-00043q-F5
	for grub-devel@gnu.org; Sat, 14 Jun 2008 14:29:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7aV2-00043Y-3y
	for grub-devel@gnu.org; Sat, 14 Jun 2008 14:29:16 -0400
Received: from [199.232.76.173] (port=49455 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7aV1-00043V-VF
	for grub-devel@gnu.org; Sat, 14 Jun 2008 14:29:16 -0400
Received: from po-out-1718.google.com ([72.14.252.158]:28411)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K7aV1-0000fb-8P
	for grub-devel@gnu.org; Sat, 14 Jun 2008 14:29:15 -0400
Received: by po-out-1718.google.com with SMTP id c31so8624208poi.1
	for <grub-devel@gnu.org>; Sat, 14 Jun 2008 11:29:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=J7+pyzZE1zS4JZdSDTZNuASpvhV8pj2yvSBXFxL3GPE=;
	b=rBuXoHC+lrV+EZkOC9wWV+w8WKnpYOqRvfcs1hU3sS/QOtcEu5w/xd3x7gnHz8BsND
	lxZJUy2ykhjseTFNnO6ZtYaI7rmp6od6nI0z92qF8nhEF+uuv+jFKjADObzsrvt6/hZY
	MaiaQ45Kvxn/pA0TFfzZRwQ7btDJc553tyXwE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=LKGRJQrIvV5FTzKWyCjHCqSGfeeGDIZmVn1AE8vZM1viIxAtRSv+UqGUwXTjBgXgdv
	akvbU6S6Cp5hEy3bQiUgaHeHfJ8o24SAL5QCdOWQyJwIK46tSPphGLVmHbIDTk01nCqz
	5VplIVxq9pHKGuXlivOXA4hTgiVCNhkULaOAc=
Received: by 10.141.48.10 with SMTP id a10mr2715397rvk.4.1213468153972;
	Sat, 14 Jun 2008 11:29:13 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Sat, 14 Jun 2008 11:29:13 -0700 (PDT)
Message-ID: <ca0f59980806141129x4d3cdd16q242159a8dd931d78@mail.gmail.com>
Date: Sun, 15 Jun 2008 02:29:13 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080614180630.GD5636@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
	<1213372559.29669.14.camel@dv>
	<ca0f59980806131005u7f2c375uf5d536e297598af6@mail.gmail.com>
	<1213388057.21899.20.camel@dv> <20080614114344.GB5636@thorin>
	<ca0f59980806140917k53181c54ld00df1847015098d@mail.gmail.com>
	<ca0f59980806141032y354f48d2o4aab4655285b2157@mail.gmail.com>
	<20080614180630.GD5636@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Sat, 14 Jun 2008 18:29:16 -0000

On Sun, Jun 15, 2008 at 2:06 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Jun 15, 2008 at 01:32:23AM +0800, Bean wrote:
>> -/* Read LEN bytes from the block BLOCK on disk DISK into the buffer BUF,
>> -   beginning with the block POS.  Apply mappings from LOG.  The blocks
>> -   have a size of LOG2BLOCKSIZE (in log2).  */
>> -grub_err_t grub_fshelp_read (grub_disk_t disk, grub_fshelp_journal_t log,
>> -                          grub_disk_addr_t block, grub_off_t pos,
>> -                          grub_size_t len, char *buf, int log2blocksize)
>> -{
>> [...]
>> -
>> -grub_disk_addr_t
>> -grub_fshelp_map_block (grub_fshelp_journal_t log, grub_disk_addr_t block)
>> -{
>
> Why are these functions removed?  I suppose they were only useful for journal
> handling?  But they predate journal support, which is a bit confusing..

Hi,

grub_fshelp_map_block is used to map a fs block to the one in journal.
grub_fshelp_read is added a few days ago to fix a mapping issue. These
two function are only used by journal.

-- 
Bean


