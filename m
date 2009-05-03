Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0imT-0003c6-FB
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 16:59:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0imQ-0003bN-R3
	for grub-devel@gnu.org; Sun, 03 May 2009 16:59:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0imL-0003WH-BZ
	for grub-devel@gnu.org; Sun, 03 May 2009 16:59:21 -0400
Received: from [199.232.76.173] (port=48337 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0imK-0003W5-Ul
	for grub-devel@gnu.org; Sun, 03 May 2009 16:59:16 -0400
Received: from mx20.gnu.org ([199.232.41.8]:49016)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1M0imK-0002ez-4x
	for grub-devel@gnu.org; Sun, 03 May 2009 16:59:16 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1M0imJ-0004nW-9v
	for grub-devel@gnu.org; Sun, 03 May 2009 16:59:15 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 03 May 2009 16:59:14 -0400
Received: from [192.168.1.151] (c-69-141-194-35.hsd1.pa.comcast.net
	[69.141.194.35])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id D3F4434C6D
	for <grub-devel@gnu.org>; Sun,  3 May 2009 16:57:55 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1241308934.4290.79.camel@accesodirecto.casa>
References: <49E3E0FB.1070907@verizon.net> <49E5A102.40701@verizon.net>
	<49E5A394.8050108@gmail.com> <49E5A91C.3000109@verizon.net>
	<49E5AA2F.1060305@gmail.com> <1240003243.6449.7.camel@localhost>
	<49E90CCD.90207@verizon.net>
	<d7ead6de0904171646w5e8f7f0dia8cf80ab1158157b@mail.gmail.com>
	<49E91862.9090103@verizon.net>
	<1240021094.19677.29.camel@accesodirecto.casa>
	<d7ead6de0904171936s12bf8b65h2e8dec77513eee2e@mail.gmail.com>
	<1241308934.4290.79.camel@accesodirecto.casa>
Content-Type: multipart/mixed; boundary="=-Q0g6FuLiOkLdQXPuzT6V"
Date: Sun, 03 May 2009 16:59:12 -0400
Message-Id: <1241384352.2442.133.camel@ct>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Sun, 03 May 2009 20:59:23 -0000


--=-Q0g6FuLiOkLdQXPuzT6V
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 8bit

On Sun, 2009-05-03 at 02:02 +0200, Javier Martín wrote:
> I am glad to inform that, with the new version of the mmap patch,
> drivemap now boots all my hd1 installs of:
> - Windows XP (Pro x64)
> - ReactOS
> - FreeDOS

I confirm that 32-bit Windows XP is working too.

> I would suggest, however, that the return type of
> grub_mmap_malign_and_register be changed to void* from char*, just like
> the return type from malloc, because it's the meaningful data type to
> indicate a pointer to generic memory _and_ it automatically casts to any
> pointer type the caller uses (which is the reason it's used in malloc).

Done.

A few comments regarding the code.

The patch adds many trailing spaces.  I suggest that you run GNU indent
on drivemap.c.  It will take care of most of the trailing spaces.
Comments will still need to be fixed.

Assembler files use different formatting in GRUB.  Also, it's better to
use meaningful names for the labels.  Label 4 is unused.

Some comments are excessive or unnecessary.  "These functions defined in
this file may be called from C" - irrelevant, we have no such functions.
Complaints that the processor is not in 64-bit mode are also useless.  I
don't understand what "bundle" means in the comments.

Why do we have duplication between grub_drivemap_int13_mapstart and
grub_drivemap_int13_size?

What is "(void) mod;"?  It doesn't prevent any warnings for me.

grub_symbol_t is already used in kern/dl.c with a different meaning.
Why not just use void?

Please use "void" in the argument list if the function takes no
arguments, as in uninstall_int13_handler().

"two arguments required" may be misleading.  In some cases, only one
argument is required, such as "-l".  Let's make drivemap without
arguments show the map.

Improved patch is attached.

-- 
Regards,
Pavel Roskin

--=-Q0g6FuLiOkLdQXPuzT6V
Content-Disposition: attachment; filename="01-drivemap.patch"
Content-Type: text/x-patch; name="01-drivemap.patch"; charset="ANSI_X3.4-1968"
Content-Transfer-Encoding: 7bit

diff --git a/commands/i386/pc/drivemap.c b/commands/i386/pc/drivemap.c
new file mode 100644
index 0000000..e56b5f0
--- /dev/null
+++ b/commands/i386/pc/drivemap.c
@@ -0,0 +1,464 @@
+/* drivemap.c - command to manage the BIOS drive mappings.  */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2008, 2009  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/machine/drivemap.h>
+#include <grub/extcmd.h>
+#include <grub/dl.h>
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/disk.h>
+#include <grub/machine/biosdisk.h>
+#include <grub/loader.h>
+#include <grub/machine/memory.h>
+
+
+#define MODNAME "drivemap"
+
+static grub_extcmd_t cmd_reghandle;
+
+/* Remember to update enum opt_idxs accordingly.  */
+static const struct grub_arg_option options[] = {
+  {"list", 'l', 0, "show the current mappings", 0, 0},
+  {"reset", 'r', 0, "reset all mappings to the default values", 0, 0},
+  {"swap", 's', 0, "perform both direct and reverse mappings", 0, 0},
+  {0, 0, 0, 0, 0, 0}
+};
+
+/* Remember to update options[] accordingly.  */
+enum opt_idxs
+{
+  OPTIDX_LIST = 0,
+  OPTIDX_RESET,
+  OPTIDX_SWAP,
+};
+
+typedef struct drivemap_node
+{
+  grub_uint8_t newdrive;
+  grub_uint8_t redirto;
+  struct drivemap_node *next;
+} drivemap_node_t;
+
+static drivemap_node_t *map_head;
+static void *insthandler_hook;
+static int handlermem_hnd;
+static grub_err_t install_int13_handler (int noret __attribute__ ((unused)));
+static grub_err_t uninstall_int13_handler (void);
+
+/* Puts the specified mapping into the table, replacing an existing mapping
+   for newdrive or adding a new one if required.  */
+static grub_err_t
+drivemap_set (grub_uint8_t newdrive, grub_uint8_t redirto)
+{
+  drivemap_node_t *mapping = 0;
+  drivemap_node_t *search = map_head;
+  while (search)
+    {
+      if (search->newdrive == newdrive)
+	{
+	  mapping = search;
+	  break;
+	}
+      search = search->next;
+    }
+
+
+  /* Check for pre-existing mappings to modify before creating a new one.  */
+  if (mapping)
+    mapping->redirto = redirto;
+  else
+    {
+      mapping = grub_malloc (sizeof (drivemap_node_t));
+      if (!mapping)
+	return grub_error (GRUB_ERR_OUT_OF_MEMORY,
+			   "cannot allocate map entry, not enough memory");
+      mapping->newdrive = newdrive;
+      mapping->redirto = redirto;
+      mapping->next = map_head;
+      map_head = mapping;
+    }
+  return GRUB_ERR_NONE;
+}
+
+/* Removes the mapping for newdrive from the table.  If there is no mapping,
+   then this function behaves like a no-op on the map.  */
+static void
+drivemap_remove (grub_uint8_t newdrive)
+{
+  drivemap_node_t *mapping = 0;
+  drivemap_node_t *search = map_head;
+  drivemap_node_t *previous = 0;
+
+  while (search)
+    {
+      if (search->newdrive == newdrive)
+	{
+	  mapping = search;
+	  break;
+	}
+      previous = search;
+      search = search->next;
+    }
+
+  if (mapping)
+    {
+      if (previous)
+	previous->next = mapping->next;
+      else			/* Entry was head of list.  */
+	map_head = mapping->next;
+      grub_free (mapping);
+    }
+}
+
+/* Given a device name, resolves its BIOS disk number and stores it in the
+   passed location, which should only be trusted if ERR_NONE is returned.  */
+static grub_err_t
+parse_biosdisk (const char *name, grub_uint8_t * disknum)
+{
+  grub_disk_t disk;
+  if (!name || *name == 0)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name empty");
+  /* Skip the first ( in (hd0) - disk_open wants just the name.  */
+  if (*name == '(')
+    name++;
+
+  disk = grub_disk_open (name);
+  if (!disk)
+    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "unknown device \"%s\"",
+		       name);
+  else
+    {
+      const enum grub_disk_dev_id id = disk->dev->id;
+      /* The following assignment is only sound if the device is indeed a
+         biosdisk.  The caller must check the return value.  */
+      if (disknum)
+	*disknum = disk->id;
+      grub_disk_close (disk);
+      if (id == GRUB_DISK_DEVICE_BIOSDISK_ID)
+	return GRUB_ERR_NONE;
+      else
+	return grub_error (GRUB_ERR_BAD_DEVICE, "%s is not a BIOS disk",
+			   name);
+    }
+}
+
+/* Given a BIOS disk number, returns its GRUB device name if it exists.
+   If the call succeeds, the resulting device string must be freed.
+   For nonexisting BIOS disk numbers, this function returns
+   GRUB_ERR_UNKNOWN_DEVICE.  */
+static grub_err_t
+revparse_biosdisk (const grub_uint8_t dnum, const char **output)
+{
+  int found = 0;
+  auto int find (const char *name);
+  int find (const char *name)
+  {
+    const grub_disk_t disk = grub_disk_open (name);
+    if (!disk)
+      return 0;
+    else
+      {
+
+	if (disk->id == dnum && disk->dev->id == GRUB_DISK_DEVICE_BIOSDISK_ID)
+	  {
+	    found = 1;
+	    if (output)
+	      *output = grub_strdup (name);
+	  }
+	grub_disk_close (disk);
+	return found;
+      }
+  }
+
+  grub_disk_dev_iterate (find);
+  if (found)
+    return GRUB_ERR_NONE;
+  else
+    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "BIOS disk %02x not found",
+		       dnum);
+}
+
+/* Given a GRUB-like device name and a convenient location, stores the
+   related BIOS disk number.  Accepts devices like \((f|h)dN\), with
+   0 <= N < 128.  */
+static grub_err_t
+tryparse_diskstring (const char *str, grub_uint8_t * output)
+{
+  if (!str || *str == 0)
+    goto fail;
+  /* Skip opening paren in order to allow both (hd0) and hd0.  */
+  if (*str == '(')
+    str++;
+  if ((str[0] == 'f' || str[0] == 'h') && str[1] == 'd')
+    {
+      grub_uint8_t bios_num = (str[0] == 'h') ? 0x80 : 0x00;
+      grub_errno = GRUB_ERR_NONE;
+      unsigned long drivenum = grub_strtoul (str + 2, 0, 0);
+      if (grub_errno != GRUB_ERR_NONE || drivenum > 127)
+	{
+	  /* N not a number or out of range.  */
+	  goto fail;
+	}
+      else
+	{
+	  bios_num |= drivenum;
+	  if (output)
+	    *output = bios_num;
+	  return GRUB_ERR_NONE;
+	}
+    }
+  else
+    goto fail;
+
+fail:
+  return grub_error (GRUB_ERR_BAD_ARGUMENT, "device format \"%s\" "
+		     "invalid: must be (f|h)dN, with 0 <= N < 128", str);
+}
+
+static grub_err_t
+grub_cmd_drivemap (struct grub_extcmd *cmd, int argc, char **args)
+{
+  if (cmd->state[OPTIDX_LIST].set || argc == 0)
+    {
+      /* Show: list mappings.  */
+      if (!map_head)
+	grub_printf ("No drives have been remapped");
+      else
+	{
+	  grub_printf ("Showing only remapped drives.\n");
+	  grub_printf ("BIOS disk #num ----> GRUB device\n");
+	  drivemap_node_t *curnode = map_head;
+	  while (curnode)
+	    {
+	      const char *dname = 0;
+	      grub_err_t err = revparse_biosdisk (curnode->redirto, &dname);
+	      if (err != GRUB_ERR_NONE)
+		return grub_error (err, "invalid mapping: non-existent disk"
+				   "or not managed by the BIOS");
+	      grub_printf ("%cD #%-3u (0x%02x)       %s\n",
+			   (curnode->newdrive & 0x80) ? 'H' : 'F',
+			   curnode->newdrive & 0x7F, curnode->newdrive,
+			   dname);
+	      curnode = curnode->next;
+	      grub_free ((char *) dname);
+	    }
+	}
+    }
+  else if (cmd->state[OPTIDX_RESET].set)
+    {
+      /* Reset: just delete all mappings, freeing their memory.  */
+      drivemap_node_t *curnode = map_head;
+      drivemap_node_t *prevnode = 0;
+      while (curnode)
+	{
+	  prevnode = curnode;
+	  curnode = curnode->next;
+	  grub_free (prevnode);
+	}
+      map_head = 0;
+    }
+  else
+    {
+      /* Neither flag: put mapping.  */
+      grub_uint8_t mapfrom = 0;
+      grub_uint8_t mapto = 0xFF;
+      grub_err_t err;
+
+      if (argc != 2)
+	return grub_error (GRUB_ERR_BAD_ARGUMENT, "two arguments required");
+
+      err = parse_biosdisk (args[0], &mapfrom);
+      if (err != GRUB_ERR_NONE)
+	return err;
+
+      /* When swapping we require both devices to be BIOS disks, but when
+         performing direct mappings we only require the 2nd argument to look
+         like a BIOS disk in order to resolve it into a BIOS disk number.  */
+      if (cmd->state[OPTIDX_SWAP].set)
+	err = parse_biosdisk (args[1], &mapto);
+      else
+	err = tryparse_diskstring (args[1], &mapto);
+      if (err != GRUB_ERR_NONE)
+	return err;
+
+      if (mapto == mapfrom)
+	{
+	  /* Reset to default.  */
+	  grub_dprintf (MODNAME, "Removing the mapping for %s (%02x)",
+			args[0], mapfrom);
+	  drivemap_remove (mapfrom);
+	}
+      else
+	{
+	  /* Set the mapping for the disk (overwrites any existing mapping).  */
+	  grub_dprintf (MODNAME, "%s %s (%02x) = %s (%02x)\n",
+			cmd->state[OPTIDX_SWAP].set ? "Swapping" : "Mapping",
+			args[1], mapto, args[0], mapfrom);
+	  err = drivemap_set (mapto, mapfrom);
+	  /* If -s, perform the reverse mapping too (only if the first was OK).  */
+	  if (cmd->state[OPTIDX_SWAP].set && err == GRUB_ERR_NONE)
+	    err = drivemap_set (mapfrom, mapto);
+	  return err;
+	}
+    }
+
+  return GRUB_ERR_NONE;
+}
+
+typedef struct __attribute__ ((packed)) int13map_node
+{
+  grub_uint8_t disknum;
+  grub_uint8_t mapto;
+} int13map_node_t;
+
+#define INT13H_OFFSET(x) ( ((grub_uint8_t*)(x)) - ((grub_uint8_t*)&grub_drivemap_int13_handler_base) )
+#define INT13H_REBASE(x) ( (void*) (handler_base + (x)) )
+#define INT13H_TONEWADDR(x) INT13H_REBASE( INT13H_OFFSET( x ) )
+
+/* Int13h handler installer - reserves conventional memory for the handler,
+   copies it over and sets the IVT entry for int13h.
+   This code rests on the assumption that GRUB does not activate any kind
+   of memory mapping apart from identity paging, since it accesses
+   realmode structures by their absolute addresses, like the IVT at 0;
+   and transforms a pmode pointer into a rmode seg:off far ptr.  */
+static grub_err_t
+install_int13_handler (int noret __attribute__ ((unused)))
+{
+  grub_size_t entries = 0;
+  drivemap_node_t *curentry = map_head;
+
+  /* Count entries to prepare a contiguous map block.  */
+  while (curentry)
+    {
+      entries++;
+      curentry = curentry->next;
+    }
+  if (entries == 0)
+    {
+      /* No need to install the int13h handler.  */
+      grub_dprintf (MODNAME, "No drives marked as remapped, installation "
+		    "of an int13h handler is not required.");
+      return GRUB_ERR_NONE;
+    }
+  else
+    {
+      /* Real mode IVT slot (seg:off far pointer) for interrupt 0x13.  */
+      grub_uint32_t *ivtslot = UINT_TO_PTR (0x0000004c);
+      /* Size of the full int13 handler "bundle", including code and map.  */
+      grub_uint64_t total_size;
+      /* Base address of the space reserved for the handler bundle.  */
+      grub_uint8_t *handler_base = 0;
+      /* Address of the map within the deployed bundle.  */
+      int13map_node_t *handler_map;
+      /* Real mode IVT entry (seg:off far pointer) for the new handler.  */
+      grub_uint32_t ivtentry;
+
+      grub_dprintf (MODNAME, "Installing int13h handler...\n");
+
+      /* Save the pointer to the old handler.  */
+      grub_drivemap_int13_oldhandler = *ivtslot;
+      grub_dprintf (MODNAME, "Old int13 handler at %04x:%04x\n",
+		    (grub_drivemap_int13_oldhandler >> 16) & 0x0ffff,
+		    grub_drivemap_int13_oldhandler & 0x0ffff);
+
+      /* Find a rmode-segment-aligned zone in conventional memory big
+         enough to hold the handler and its data.  */
+      total_size = INT13H_OFFSET(&grub_drivemap_int13_mapstart)
+	+ (entries + 1) * sizeof (int13map_node_t);
+      grub_dprintf (MODNAME, "Payload is %llu bytes long\n", total_size);
+      handler_base =
+	grub_mmap_malign_and_register (16, total_size,
+				       &handlermem_hnd,
+				       GRUB_MACHINE_MEMORY_RESERVED,
+				       GRUB_MMAP_MALLOC_LOW);
+      if (!handler_base)
+	return grub_error (GRUB_ERR_OUT_OF_MEMORY, "Could not reserve "
+			   "memory for the int13h handler");
+
+      /* Copy int13h handler bundle to reserved area.  */
+      grub_dprintf (MODNAME, "Reserved memory at %p, copying handler...\n",
+		    handler_base);
+      grub_memcpy (handler_base, &grub_drivemap_int13_handler_base,
+		   INT13H_OFFSET(&grub_drivemap_int13_mapstart));
+
+      /* Copy the mappings to the reserved area.  */
+      curentry = map_head;
+      grub_size_t i;
+      handler_map = INT13H_TONEWADDR (&grub_drivemap_int13_mapstart);
+      grub_dprintf (MODNAME, "Target map at %p, copying mappings...\n",
+		    handler_map);
+      for (i = 0; i < entries && curentry; ++i, curentry = curentry->next)
+	{
+	  handler_map[i].disknum = curentry->newdrive;
+	  handler_map[i].mapto = curentry->redirto;
+	  grub_dprintf (MODNAME, "\t#%d: 0x%02x <- 0x%02x\n", i,
+			handler_map[i].disknum, handler_map[i].mapto);
+	}
+      /* Signal end-of-map.  */
+      handler_map[i].disknum = 0;
+      handler_map[i].mapto = 0;
+      grub_dprintf (MODNAME, "\t#%d: 0x00 <- 0x00 (end)\n", i);
+
+      /* Install our function as the int13h handler in the IVT.  */
+      ivtentry = ((grub_uint32_t) handler_base) << 12;	/* Segment address.  */
+      ivtentry |=
+	(grub_uint16_t) INT13H_OFFSET (&grub_drivemap_int13_handler);
+      grub_dprintf (MODNAME, "New int13 handler IVT pointer: %04x:%04x\n",
+		    (ivtentry >> 16) & 0x0ffff, ivtentry & 0x0ffff);
+      *ivtslot = ivtentry;
+
+      return GRUB_ERR_NONE;
+    }
+}
+
+static grub_err_t
+uninstall_int13_handler (void)
+{
+  grub_uint32_t *ivtslot = UINT_TO_PTR (0x0000004c);
+
+  if (!grub_drivemap_int13_oldhandler)
+    return GRUB_ERR_NONE;
+
+  *ivtslot = grub_drivemap_int13_oldhandler;
+  grub_mmap_free_and_unregister (handlermem_hnd);
+  grub_drivemap_int13_oldhandler = 0;
+
+  return GRUB_ERR_NONE;
+}
+
+GRUB_MOD_INIT (drivemap)
+{
+  cmd_reghandle = grub_register_extcmd (MODNAME, grub_cmd_drivemap,
+					GRUB_COMMAND_FLAG_BOTH,
+					MODNAME
+					" -l | -r | [-s] grubdev biosdisk",
+					"Manage the BIOS drive mappings",
+					options);
+  insthandler_hook =
+    grub_loader_register_preboot_hook (&install_int13_handler,
+				       &uninstall_int13_handler,
+				       GRUB_LOADER_PREBOOT_HOOK_PRIO_NORMAL);
+}
+
+GRUB_MOD_FINI (drivemap)
+{
+  grub_loader_unregister_preboot_hook (insthandler_hook);
+  insthandler_hook = 0;
+  grub_unregister_extcmd (cmd_reghandle);
+}
diff --git a/commands/i386/pc/drivemap_int13h.S b/commands/i386/pc/drivemap_int13h.S
new file mode 100644
index 0000000..66fa05c
--- /dev/null
+++ b/commands/i386/pc/drivemap_int13h.S
@@ -0,0 +1,84 @@
+/* drivemap_int13h.S - interrupt handler for the BIOS drive remapper */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2008, 2009  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/symbol.h>
+
+#define GRUB_DRIVEMAP_INT13H_OFFSET(x) ((x) - grub_drivemap_int13_handler_base)
+
+/* Copy starts here.  When deployed, this label must be segment-aligned.  */
+VARIABLE(grub_drivemap_int13_handler_base)
+
+/* Far pointer to the old handler.  Stored as a CS:IP in the style of real-mode
+   IVT entries (thus PI:SC in mem).  */
+VARIABLE(grub_drivemap_int13_oldhandler)
+	.word 0x0, 0x0
+
+/* Drivemap module bundle - INT 13h handler - BIOS HD map.  */
+/* We need to use relative addressing, and with CS to top it all, since we
+   must make as few changes to the registers as possible.  */
+.code16
+FUNCTION(grub_drivemap_int13_handler)
+	push	%bp
+	mov	%sp, %bp
+
+	/* Map the drive number (always in DL?).  */
+	push	%ax
+	push	%bx
+	push	%si
+	mov	$GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_mapstart), %bx
+	xor	%si, %si
+
+more_remaining:
+	movw	%cs:(%bx,%si), %ax
+	cmp	%ah, %al
+	jz	not_found /* DRV=DST => map end - drive not remapped, keep DL.  */
+	cmp	%dl, %al
+	jz	found /* Found - drive remapped, modify DL.  */
+	add	$2, %si
+	jmp	more_remaining /* Not found, but more remaining, loop.  */
+
+found:
+	mov	%ah, %dl
+
+not_found:
+	pop	%si
+	pop	%bx
+	pop	%ax
+
+	push	%bp
+	/* Simulate interrupt call: push flags and do a far call in order to set
+	   the stack the way the old handler expects it so that its iret works.  */
+	push	6(%bp)
+	movw	(%bp), %bp  /* Restore the caller BP (is this needed and/or sensible?).  */
+	lcall	*%cs:GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_oldhandler)
+	pop	%bp /* The pushed flags were removed by iret.  */
+	/* Set the saved flags to what the int13h handler returned.  */
+	push	%ax
+	pushf
+	pop	%ax
+	movw	%ax, 6(%bp)
+	pop	%ax
+	mov	%bp, %sp
+	pop	%bp
+	iret
+
+/* This label MUST be at the end of the copied block, since the installer code
+   reserves additional space for mappings at runtime and copies them over it.  */
+.align 2
+VARIABLE(grub_drivemap_int13_mapstart)
diff --git a/conf/i386-pc.rmk b/conf/i386-pc.rmk
index 6c9100f..ed60d53 100644
--- a/conf/i386-pc.rmk
+++ b/conf/i386-pc.rmk
@@ -185,7 +185,15 @@ pkglib_MODULES = biosdisk.mod chain.mod \
 	aout.mod bsd.mod pxe.mod pxecmd.mod datetime.mod date.mod \
 	datehook.mod lsmmap.mod ata_pthru.mod hdparm.mod \
 	usb.mod uhci.mod ohci.mod usbtest.mod usbms.mod usb_keyboard.mod \
-	efiemu.mod mmap.mod acpi.mod
+	efiemu.mod mmap.mod acpi.mod drivemap.mod
+
+# For drivemap.mod.
+drivemap_mod_HEADERS = machine/drivemap.h
+drivemap_mod_SOURCES = commands/i386/pc/drivemap.c \
+                       commands/i386/pc/drivemap_int13h.S
+drivemap_mod_ASFLAGS = $(COMMON_ASFLAGS)
+drivemap_mod_CFLAGS = $(COMMON_CFLAGS)
+drivemap_mod_LDFLAGS = $(COMMON_LDFLAGS)
 
 # For efiemu.mod.
 efiemu_mod_SOURCES = efiemu/main.c efiemu/i386/loadcore32.c \
diff --git a/include/grub/i386/pc/drivemap.h b/include/grub/i386/pc/drivemap.h
new file mode 100644
index 0000000..f26f4d6
--- /dev/null
+++ b/include/grub/i386/pc/drivemap.h
@@ -0,0 +1,38 @@
+/* drivemap.h - command to manage the BIOS drive mappings.  */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2008  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#ifndef GRUB_DRIVEMAP_MACHINE_HEADER
+#define GRUB_DRIVEMAP_MACHINE_HEADER	1
+
+#include <grub/types.h>
+
+/* Realmode far ptr (2 * 16b) to the previous INT13h handler.  */
+extern grub_uint32_t grub_drivemap_int13_oldhandler;
+
+/* Start of the handler bundle.  */
+extern void grub_drivemap_int13_handler_base;
+
+/* Start of the drive mappings area (space reserved at runtime).  */
+extern void grub_drivemap_int13_mapstart;
+
+/* The assembly function to replace the old INT13h handler. It should not be
+   called because it does not follow any C callspecs and returns with IRET.  */
+extern void grub_drivemap_int13_handler;
+
+#endif /* ! GRUB_DRIVEMAP_MACHINE_HEADER */

--=-Q0g6FuLiOkLdQXPuzT6V--


