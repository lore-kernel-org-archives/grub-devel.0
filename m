Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUhcr-0001vn-3W
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2016 16:21:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43522)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wink@saville.com>) id 1aUhco-0001vM-In
	for grub-devel@gnu.org; Sat, 13 Feb 2016 16:21:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wink@saville.com>) id 1aUhcn-0006HT-N9
	for grub-devel@gnu.org; Sat, 13 Feb 2016 16:21:06 -0500
Received: from mail-io0-x22b.google.com ([2607:f8b0:4001:c06::22b]:34670)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wink@saville.com>) id 1aUhcn-0006HJ-Hx
	for grub-devel@gnu.org; Sat, 13 Feb 2016 16:21:05 -0500
Received: by mail-io0-x22b.google.com with SMTP id 9so125003254iom.1
	for <grub-devel@gnu.org>; Sat, 13 Feb 2016 13:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=saville-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=LlOCV9iiT+cUX87kLkRCnBICZ//zsQ7sMFG/7NPZgNo=;
	b=eOI0qyznetYXmWvYiIyl3DcJW/UNH6ZlGhHq9CEKiwoQ71dpw6begGBOysjThZSLw4
	owxJlULNkXNf5po++jKdKpbacI1Rh6q9UhYb8rlYT/XlU1JpE778+4yeg2vxueqkUvES
	Zh3MGd76cOg8mhpb/15RfSOl10rYjj5PW3TQ/xvkpD9aW2RfFbL9S6GyOcg9lqjOYcnx
	+G7DG7RoBwAffysat0Gkv0ea7vw8oFbvncbfu8kxnwa3O/a1T8HRadYVWIOqEk3qFQAQ
	0NisQjMXahYuO9obR8Ne53ebMaQ4Zk8SW6zMxD8SNioM8d4g7b+jP5wkLk6tSoOLh+Rn
	fs5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to
	:content-type;
	bh=LlOCV9iiT+cUX87kLkRCnBICZ//zsQ7sMFG/7NPZgNo=;
	b=ecxcUQgyxd0BgiWkl2t36Knjllm8v0JnkkV6iU5T2VNfSNR98Dhr6BIX/AN+tQFFlF
	IRfqWRx756lHUbZHbBbpIgSo5TNgysokBURpMWMMl0He4CoSZsrUbo3QqrS82ZWUFZmX
	4jZDaIkjEShHaMEljSQ0I4K+tbWeHxA+7rPHZW18s+xSUkcsglp0DYWgXmVABSiLiZcZ
	Sl5fQPSKG9SPt1cjyHEDnl0QvMwQCCz62Lj/xYF4SG30WDEFmhz3cvtq1OUBpvopHQ2W
	pcYdMiAP/dqMDkyQ4DloTmBTbQyQl9GMsk/pNvkwa0t5uUxhJHwwCG/Y73uDlaN1vlx+
	7j6A==
X-Gm-Message-State: AG10YORQrOhJaoKpWqkms7qglMGehosHICyhJlk9OR6OwKMmuCaXgQN7N8fEISvWMXnJ6f81kWCnFvGWagGiaw==
X-Received: by 10.107.163.137 with SMTP id m131mr10135736ioe.1.1455398464719; 
	Sat, 13 Feb 2016 13:21:04 -0800 (PST)
MIME-Version: 1.0
Received: by 10.79.73.2 with HTTP; Sat, 13 Feb 2016 13:20:45 -0800 (PST)
From: Wink Saville <wink@saville.com>
Date: Sat, 13 Feb 2016 13:20:45 -0800
Message-ID: <CAKk8ispV-s2Ts7HCYLOUjucaSfNXMF0uM6n1eA18xkWYnmQ1rw@mail.gmail.com>
Subject: multiboot_mmap_entry.zero isn't zero
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22b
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
X-List-Received-Date: Sat, 13 Feb 2016 21:21:07 -0000

I'm processing multiboot_tag_mmap and the multiboot_mmap_entry.zero
isn't zero. As best as I can tell grub isn't initializing it. Here is
the code from grub-core/loader/i386/multiboot_mbi.c:

/* Helper for grub_fill_multiboot_mmap.  */
static int
grub_fill_multiboot_mmap_iter (grub_uint64_t addr, grub_uint64_t size,
       grub_memory_type_t type, void *data)
{
  struct multiboot_mmap_entry **mmap_entry = data;

  (*mmap_entry)->addr = addr;
  (*mmap_entry)->len = size;
  (*mmap_entry)->type = type;
  (*mmap_entry)->size = sizeof (struct multiboot_mmap_entry) - sizeof
((*mmap_entry)->size);
  (*mmap_entry)++;

  return 0;
}

And similar code in grub-core/loader/multiboot_mbi2.c:

/* Helper for grub_fill_multiboot_mmap.  */
static int
grub_fill_multiboot_mmap_iter (grub_uint64_t addr, grub_uint64_t size,
       grub_memory_type_t type, void *data)
{
  struct multiboot_mmap_entry **mmap_entry = data;

  (*mmap_entry)->addr = addr;
  (*mmap_entry)->len = size;
  (*mmap_entry)->type = type;
  (*mmap_entry)++;

  return 0;
}

And I'd expect to see:

(*mmap_entry)->zero = 0;

Is there a reason its not being zeroed?

-- Wink

