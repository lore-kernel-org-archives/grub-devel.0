Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IFn6m-0004GE-90
	for mharc-grub-devel@gnu.org; Tue, 31 Jul 2007 04:29:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IFn6i-0004Er-Gw
	for grub-devel@gnu.org; Tue, 31 Jul 2007 04:29:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IFn6h-0004EO-I3
	for grub-devel@gnu.org; Tue, 31 Jul 2007 04:29:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IFn6g-0004EE-3V
	for grub-devel@gnu.org; Tue, 31 Jul 2007 04:29:30 -0400
Received: from py-out-1112.google.com ([64.233.166.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IFn6f-0002gZ-L8
	for grub-devel@gnu.org; Tue, 31 Jul 2007 04:29:29 -0400
Received: by py-out-1112.google.com with SMTP id f31so3635865pyh
	for <grub-devel@gnu.org>; Tue, 31 Jul 2007 01:29:28 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=RFgc9L91hoQDKma4WqW27f1xz4KLt1xhG0Bo9sGfWYVKtoNLKUWX7Px2h5Rqrm2NJjAPSz0zKSZ7Ua+qppBZccPhk3SkdGyrkZ8jY9o74KRCMUJ+F6QLehrqQXyU6WdprvRDPaf4CjittExCz+0LE31wF1/f0/OpTWlKocDOTjY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=hgGFg1xRneqDU7z+GiyarwcsIsj7rS6Ee+ig8LmP51mHje3KrMDZKvc21/EJ/U/4QIe05OUIYE7nQxsA820IZE7TwCiRwVcZXK13EX+2axN0xBvOn51lEILWgb0eaEDiCGxy7dHH8rUeJXKxNBrHyo5EKfEkGvakSSHTi0MIIMc=
Received: by 10.65.232.19 with SMTP id j19mr10146217qbr.1185870568377;
	Tue, 31 Jul 2007 01:29:28 -0700 (PDT)
Received: by 10.64.48.11 with HTTP; Tue, 31 Jul 2007 01:29:28 -0700 (PDT)
Message-ID: <ca0f59980707310129x128a532eua54fe29b29899bf5@mail.gmail.com>
Date: Tue, 31 Jul 2007 16:29:28 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Problem with the blocklist command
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
X-List-Received-Date: Tue, 31 Jul 2007 08:29:33 -0000

Hi,

I notice that the output of blocklist command is quite strange. After
some debuging, I think
the problem may be caused by the compiler.

static grub_err_t
grub_cmd_blocklist (struct grub_arg_list *state __attribute__ ((unused)),
		    int argc, char **args)
{
  grub_file_t file;
  char buf[GRUB_DISK_SECTOR_SIZE];
  unsigned long start_sector = 0;
  unsigned num_sectors = 0;
  int num_entries = 0;
  grub_disk_addr_t part_start = 0;
  auto void read_blocklist (grub_disk_addr_t sector, unsigned offset,
			    unsigned length);
  auto void print_blocklist (grub_disk_addr_t sector, unsigned num,
			     unsigned offset, unsigned length);

  void read_blocklist (grub_disk_addr_t sector, unsigned offset,
		       unsigned length)
    {
      grub_printf("2- %llu\n", part_start);
      if (num_sectors > 0)
	{
	  if (start_sector + num_sectors == sector
	      && offset == 0 && length == GRUB_DISK_SECTOR_SIZE)
	    {
	      num_sectors++;
	      return;
	    }
	
	  print_blocklist (start_sector, num_sectors, 0, 0);
	  num_sectors = 0;
	}

      if (offset == 0 && length == GRUB_DISK_SECTOR_SIZE)
	{
	  start_sector = sector;
	  num_sectors++;
	}
      else
	print_blocklist (sector, 0, offset, length);
    }

  void print_blocklist (grub_disk_addr_t sector, unsigned num,
			unsigned offset, unsigned length)
    {
      grub_printf("3- %llu\n", part_start);
      if (num_entries++)
	grub_printf (",");

      grub_printf ("%llu", sector - part_start);
      if (num > 0)
	grub_printf ("+%u", num);
      if (offset != 0 || length != 0)
	grub_printf ("[%u-%u]", offset, offset + length);
    }

  if (argc < 1)
    return grub_error (GRUB_ERR_BAD_ARGUMENT, "no file specified");

  file = grub_file_open (args[0]);
  if (! file)
    return grub_errno;

  if (! file->device->disk)
    return grub_error (GRUB_ERR_BAD_DEVICE,
		       "this command is available only for disk devices.");

  if (file->device->disk->partition)
    part_start = grub_partition_get_start (file->device->disk->partition);
  grub_printf("1- %llu\n", part_start);

  file->read_hook = read_blocklist;

  while (grub_file_read (file, buf, sizeof (buf)) > 0)
    ;

  if (num_sectors > 0)
    print_blocklist (start_sector, num_sectors, 0, 0);

  grub_file_close (file);

  return grub_errno;
}

I blocklist a very small file, it shows
1- 32
2- 32
3- 17294103305076670291

If I define part_start as a global variable, the ouput is ok.

I don't know if this is a compiler related bug, my gcc version is

gcc version 4.1.2 20061028 (prerelease) (Debian 4.1.1-19)

btw, I'm curious to know how local variable part_start is passed to
hook function
read_blocklist.

--
Bean


