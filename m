Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQ6zk-0008LC-7l
	for mharc-grub-devel@gnu.org; Mon, 04 Aug 2008 16:49:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQ6zi-0008KX-H8
	for grub-devel@gnu.org; Mon, 04 Aug 2008 16:49:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQ6zg-0008Jl-L8
	for grub-devel@gnu.org; Mon, 04 Aug 2008 16:49:30 -0400
Received: from [199.232.76.173] (port=57727 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQ6zg-0008JY-F0
	for grub-devel@gnu.org; Mon, 04 Aug 2008 16:49:28 -0400
Received: from smtp-vbr14.xs4all.nl ([194.109.24.34]:1843)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KQ6zf-0004dp-NQ
	for grub-devel@gnu.org; Mon, 04 Aug 2008 16:49:28 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr14.xs4all.nl (8.13.8/8.13.8) with ESMTP id m74KnN7O008045
	for <grub-devel@gnu.org>; Mon, 4 Aug 2008 22:49:24 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1215137528.26019.58.camel@localhost> <87bq0sibu0.fsf@xs4all.nl>
	<1216601741.8334.122.camel@localhost> <877ib1khe9.fsf@xs4all.nl>
	<1217806150.9634.24.camel@localhost>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 04 Aug 2008 22:51:58 +0200
In-Reply-To: <1217806150.9634.24.camel@localhost> (Javier =?iso-8859-1?Q?M?=
	=?iso-8859-1?Q?art=EDn's?= message of
	"Mon, 04 Aug 2008 01:29:09 +0200")
Message-ID: <87iqug33m9.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Drivemap module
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
X-List-Received-Date: Mon, 04 Aug 2008 20:49:30 -0000

Javier Mart=C3=ADn <lordhabbit@gmail.com> writes:

> After your latest replay, I "reevaluated" my stubbornness WRT some of
> your advices, and I've changed a few things:
>
> - Variables are now declared (and, if possible, initialized) before
> precondition checks, even simple ones. The install_int13_handler
> function has not been modified, however, since I find it a bit
> nonsensical to put bunch of declarations without an obvious meaning just
> after the "else" line:
>       grub_uint32_t *ivtslot;
>       grub_uint16_t *bpa_freekb;
>       grub_size_t total_size;
>       grub_uint16_t payload_sizekb;
>       grub_uint8_t *handler_base;
>       int13map_node_t *handler_map;
>       grub_uint32_t ivtentry;

Please understand me correctly.  Code just has to be written according
to our coding standards before it can and will be included.  We can
discuss things endlessly but we will simply stick to the GNU Coding
Standards as you might expect.

I hope you can appreciate that all code of GRUB has the same coding
style, if you like this style or not.

> - Only one declaration per line: even though C is a bit absurd in not
> recognizing T* as a first class type and instead thinking of * as a
> qualifier to the variable name; and even though my code does not incur
> into such ambiguities.
> - Comments moved as you required, reworded as needed
> - Extensive printf showing quasi-help in the "show" mode trimmed down to
> just the first sentence.
> - Internal helper functions now use the standard error handling, i.e.
> return grub_error (err, fmt, ...)
> - Comment about the strange "void" type instead of "void*" rephrased to
> be clearer

Thanks a lot!

> There is, however, one point in which I keep my objection: comparisons
> between a variable and a constant should be of the form CONSTANT =3D=3D
> variable and not in the reverse order, since an erroneous but quite
> possible change of =3D=3D for =3D results in a compile-time error instead=
 of a
> _extremely_ difficult to trace runtime bug. Such kind of bugs are quite
> excruciating to find in userspace applications within an IDE, so I can't
> even consider the pain to debug them in a bootloader.

I understand your concern, nevertheless, can you please change it?

> WRT accepting raw BIOS disk numbers, I agree with you in principle, but
> I'm keeping the functionality for now, since I don't quite like the
> "drivemap (hd0) (hd1)" syntax - which device is which?. I'd rather have
> something akin to "drivemap (hd0) (bios:hd1)", but I want to hear the
> opinions of people in this list.

I personally do not care a lot if BIOS disk numbers are used.
Although I do not see why it is useful.

As for the syntax, I would prefer something more GRUB2ish, like:

map --bios=3D(hd0) --os=3D(hd1)

Or so, perhaps the long argument names can be chosen in a more clever
way :-)


> The new version of the patch is attached, and here is my suggested CLog:
>
> 2008-08-XX  Javier Martin  <lordhabbit@gmail.com>

(newline)

>         =EF=BB=BF* commands/i386/pc/drivemap.c : New file.
>         * commands/i386/pc/drivemap_int13h.S : New file.
>         =EF=BB=BF* conf/i386-pc.rmk (pkglib_MODULES) : Added drivemap.mod
>         (drivemap_mod_SOURCES) : New variable
>         (drivemap_mod_ASFLAGS) : Likewise
>         =EF=BB=BF(drivemap_mod_CFLAGS) : Likewise
>         =EF=BB=BF(drivemap_mod_LDFLAGS) : Likewise
>         =EF=BB=BF* include/grub/loader.h (grub_loader_register_preboot) :=
 New
>         function prototype. Register a new pre-boot handler

No need how the change is used or why it was added.

>         (grub_loader_unregister_preboot) : Likewise. Unregister handler

Same here.

>         (grub_preboot_hookid) : New typedef. Registered hook "handle"

Same here.

>         =EF=BB=BF* kern/loader.c =EF=BB=BF(grub_loader_register_preboot) =
: New function.
>         (grub_loader_unregister_preboot) : Likewise.
>         (preboot_hooks) : New variable. Linked list of preboot hooks

Same here.

>         (grub_loader_boot) : Call the list of preboot-hooks before the
>         actual loader

What's the `=EF=BB=BF'?

Please do not add a space before the ":"=20


Some comments can be found below.  Can you please fix the code mention
in the review and similar code?  I really want the code to be just
like any other GRUB code.  Please understand that we have to maintain
this in the future.  If everyone would use his own codingstyle, GRUB
would become unmaintainable.

> Index: commands/i386/pc/drivemap.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- commands/i386/pc/drivemap.c	(revisi=C3=B3n: 0)
> +++ commands/i386/pc/drivemap.c	(revisi=C3=B3n: 0)
> @@ -0,0 +1,417 @@
> +/* drivemap.c - command to manage the BIOS drive mappings.  */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2008  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/normal.h>
> +#include <grub/dl.h>
> +#include <grub/mm.h>
> +#include <grub/misc.h>
> +#include <grub/disk.h>
> +#include <grub/loader.h>
> +#include <grub/machine/loader.h>
> +#include <grub/machine/biosdisk.h>
> +
> +#define MODNAME "drivemap"
> +
> +static const struct grub_arg_option options[] =3D {
> +  {"list", 'l', 0, "show the current mappings", 0, 0},
> +  {"reset", 'r', 0, "reset all mappings to the default values", 0, 0},
> +  {0, 0, 0, 0, 0, 0}
> +};
> +
> +/* Syms/vars/funcs exported from drivemap_int13h.S - start.  */
> +
> +/* Realmode far ptr =3D 2 * 16b */
> +extern grub_uint32_t grub_drivemap_int13_oldhandler;
> +/* Size of the section to be copied */
> +extern grub_uint16_t grub_drivemap_int13_size;
> +
> +/* This type is used for imported assembly labels, takes no storage and =
is only
> +   used to take the symbol address with &label.  Do NOT put void* here. =
 */
> +typedef void grub_symbol_t;
> +extern grub_symbol_t grub_drivemap_int13_handler_base;
> +extern grub_symbol_t grub_drivemap_int13_mapstart;
> +
> +void grub_drivemap_int13_handler (void);

The lines above belong in a header file.

> +/* Syms/vars/funcs exported from drivemap_int13h.S - end.  */
> +
> +
> +static grub_preboot_hookid insthandler_hook;
> +
> +typedef struct drivemap_node
> +{
> +  grub_uint8_t newdrive;
> +  grub_uint8_t redirto;
> +  struct drivemap_node *next;
> +} drivemap_node_t;
> +
> +static drivemap_node_t *drivemap =3D 0;

No need to set this to zero.

> +static grub_err_t install_int13_handler (void);
> +
> +/* Puts the specified mapping into the table, replacing an existing mapp=
ing
> +   for newdrive or adding a new one if required.  */
> +static grub_err_t
> +drivemap_set (grub_uint8_t newdrive, grub_uint8_t redirto)
> +

Please do not add a newline here.

> +{
> +  drivemap_node_t *mapping =3D 0;
> +  drivemap_node_t *search =3D drivemap;
> +  while (search)
> +    {
> +      if (search->newdrive =3D=3D newdrive)
> +        {
> +          mapping =3D search;
> +          break;
> +        }
> +      search =3D search->next;
> +    }
> +
> +=20=20
> +  /* Check for pre-existing mappings to modify before creating a new one=
.  */
> +  if (mapping)
> +    mapping->redirto =3D redirto;
> +  else=20
> +    {
> +      mapping =3D grub_malloc (sizeof (drivemap_node_t));
> +      if (!mapping)
> +        return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> +                           "cannot allocate map entry, not enough memory=
");
> +      mapping->newdrive =3D newdrive;
> +      mapping->redirto =3D redirto;
> +      mapping->next =3D drivemap;
> +      drivemap =3D mapping;
> +    }
> +  return GRUB_ERR_NONE;
> +}
> +
> +/* Removes the mapping for newdrive from the table.  If there is no mapp=
ing,
> +   then this function behaves like a no-op on the map.  */
> +static void
> +drivemap_remove (grub_uint8_t newdrive)
> +{
> +  drivemap_node_t *mapping =3D 0;
> +  drivemap_node_t *search =3D drivemap;
> +  drivemap_node_t *previous =3D 0;
> +  while (search)
> +    {
> +      if (search->newdrive =3D=3D newdrive)
> +        {
> +          mapping =3D search;
> +          break;
> +        }
> +      previous =3D search;
> +      search =3D search->next;
> +    }
> +  if (mapping) /* Found.  */

You forgot one.

> +    {
> +      if (previous)
> +        previous->next =3D mapping->next;
> +      else /* Entry was head of list.  */
> +        drivemap =3D mapping->next;
> +      grub_free (mapping);
> +    }
> +}
> +
> +/* Given a device name, resolves its BIOS disk number and stores it in t=
he
> +   passed location, which should only be trusted if ERR_NONE is returned=
.  */
> +static grub_err_t
> +parse_biosdisk (const char *name, grub_uint8_t *disknum)
> +{
> +  grub_disk_t disk;
> +  if (!name || 0 =3D=3D *name)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name empty");
> +  /* Skip the first ( in (hd0) - disk_open wants just the name.  */
> +  if (*name =3D=3D '(')
> +    name++;
> +=20=20
> +  disk =3D grub_disk_open (name);
> +  if (!disk)
> +    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "unknown device \"%s\"",=
 name);
> +  else
> +    {
> +      const enum grub_disk_dev_id id =3D disk->dev->id;
> +      /* The following assignment is only sound if the device is indeed a
> +         biosdisk.  The caller must check the return value.  */
> +      if (disknum)
> +        *disknum =3D disk->id;
> +      grub_disk_close (disk);
> +      if (GRUB_DISK_DEVICE_BIOSDISK_ID =3D=3D id)
> +        return GRUB_ERR_NONE;
> +      else return grub_error (GRUB_ERR_BAD_DEVICE, "%s is not a BIOS dis=
k", name);
> +    }
> +}
> +
> +/* Given a BIOS disk number, returns its GRUB device name if it exists.
> +   For nonexisting BIOS dnums, this function returns ERR_UNKNOWN_DEVICE.=
  */

This is GRUB_ERR_UNKNOWN_DEVICE

> +static grub_err_t
> +revparse_biosdisk(const grub_uint8_t dnum, const char **output)
> +{
> +  int found =3D 0;
> +  auto int find (const char *name);
> +  int find (const char *name)
> +  {
> +    const grub_disk_t disk =3D grub_disk_open (name);
> +    if (!disk)
> +      return 0;
> +    else
> +      {
> +        if (disk->id =3D=3D dnum && GRUB_DISK_DEVICE_BIOSDISK_ID =3D=3D =
disk->dev->id)
> +          {
> +            found =3D 1;
> +            if (output)
> +              *output =3D name;
> +          }
> +        grub_disk_close (disk);
> +        return found;
> +      }
> +  }
> +
> +  grub_disk_dev_iterate (find);
> +  if (found)
> +    return GRUB_ERR_NONE;
> +  else return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "BIOS disk %d not fou=
nd", dnum);

Please change this.

> +}
> +
> +/* Given a GRUB-like device name and a convenient location, stores the r=
elated
> +   BIOS disk number.  Accepts devices like \((f|h)dN\), with 0 <=3D N < =
128.  */
> +static grub_err_t
> +tryparse_diskstring (const char *str, grub_uint8_t *output)
> +{
> +  if (!str || 0 =3D=3D *str)
> +    goto fail;
> +  /* Skip opening paren in order to allow both (hd0) and hd0.  */
> +  if (*str =3D=3D '(')
> +    str++;
> +  if ((str[0] =3D=3D 'f' || str[0] =3D=3D 'h') && str[1] =3D=3D 'd')
> +    {
> +      grub_uint8_t bios_num =3D (str[0] =3D=3D 'h')? 0x80 : 0x00;
> +      grub_errno =3D GRUB_ERR_NONE;
> +      unsigned long drivenum =3D grub_strtoul (str + 2, 0, 0);
> +      if (grub_errno !=3D GRUB_ERR_NONE || drivenum > 127)
> +        /* N not a number or out of range */
> +        goto fail;

Can you put this between braces, now comment was added.

> +      else
> +        {
> +          bios_num |=3D drivenum;
> +          if (output)
> +            *output =3D bios_num;
> +          return GRUB_ERR_NONE;
> +        }
> +    }
> +  else goto fail;

...

> +fail:
> +  return grub_error (GRUB_ERR_BAD_ARGUMENT, "device format \"%s\" invali=
d: must"
> +                     "be (f|h)dN, with 0 <=3D N < 128", str);
> +}
> +
> +static grub_err_t
> +grub_cmd_drivemap (struct grub_arg_list *state, int argc, char **args)
> +{
> +  if (state[0].set)
> +    {
> +      /* Show: list mappings.  */
> +      if (!drivemap)
> +        grub_printf ("No drives have been remapped");
> +      else
> +        {
> +          grub_printf ("Showing only remapped drives.\n");
> +          grub_printf ("Mapped\tGRUB\n");
> +          drivemap_node_t *curnode =3D drivemap;
> +          while (curnode)
> +            {
> +              const char *dname =3D 0;
> +              grub_err_t err =3D revparse_biosdisk (curnode->redirto, &d=
name);
> +              if (err !=3D GRUB_ERR_NONE)
> +                return grub_error (err, "invalid mapping: non-existent d=
isk"
> +                                        "or not managed by the BIOS");
> +              grub_printf("0x%02x\t%4s\n", curnode->newdrive, dname);
> +              curnode =3D curnode->next;
> +            }
> +        }
> +    }
> +  else if (state[1].set)
> +    {
> +      /* Reset: just delete all mappings, freeing their memory.  */
> +      drivemap_node_t *curnode =3D drivemap;
> +      drivemap_node_t *prevnode =3D 0;
> +      while (curnode)
> +        {
> +          prevnode =3D curnode;
> +          curnode =3D curnode->next;
> +          grub_free (prevnode);
> +        }
> +      drivemap =3D 0;
> +    }
> +  else
> +    {
> +      /* Neither flag: put mapping */

".  */

> +      grub_uint8_t mapfrom =3D 0;
> +      grub_uint8_t mapto =3D 0xFF;
> +      grub_err_t err;
> +=20=20=20=20=20=20
> +      if (argc !=3D 2)
> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, "two arguments require=
d");
> +
> +      err =3D parse_biosdisk (args[0], &mapfrom);
> +      if (err !=3D GRUB_ERR_NONE)
> +        return err;
> +
> +      err =3D tryparse_diskstring (args[1], &mapto);
> +      if (err !=3D GRUB_ERR_NONE) /* Not a disk string. Maybe a raw num =
then?  */

Please move this up.

> +        {=20=20=20=20
> +          grub_errno =3D GRUB_ERR_NONE;
> +          unsigned long num =3D grub_strtoul (args[1], 0, 0);
> +          if (grub_errno !=3D GRUB_ERR_NONE || num > 0xFF)  /* Not a raw=
 num or too high.  */
> +            return grub_error (grub_errno,
> +                              "Target specifier must be of the form (fdN=
) or "
> +                              "(hdN), with 0 <=3D N < 128; or a plain de=
c/hex "
> +                              "number between 0 and 255");
> +          else mapto =3D (grub_uint8_t)num;
> +        }
> +=20=20=20=20=20=20
> +      if (mapto =3D=3D mapfrom)  /* Reset to default.  */

Same here.

> +        {
> +          grub_dprintf (MODNAME, "Removing the mapping for %s (%02x)", a=
rgs[0], mapfrom);
> +          drivemap_remove (mapfrom);
> +        }
> +      else  /* Map.  */

Please move the comment inside the braces below.

> +        {
> +          grub_dprintf (MODNAME, "Mapping %s (%02x) to %02x\n", args[0],=
 mapfrom, mapto);
> +          return drivemap_set ((grub_uint8_t)mapto, mapfrom);
> +        }
> +    }
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +typedef struct __attribute__ ((packed)) int13map_node
> +{
> +  grub_uint8_t disknum;
> +  grub_uint8_t mapto;
> +} int13map_node_t;
> +
> +/* The min amount of mem that must remain free after installing the hand=
ler.
> +   32 KiB is just above 0x7C00-0x7E00, where the bootsector is loaded.  =
*/
> +#define MIN_FREE_MEM_KB 32
> +#define INT13H_OFFSET(x) ( ((grub_uint8_t*)(x)) - ((grub_uint8_t*)&grub_=
drivemap_int13_handler_base) )
> +#define INT13H_REBASE(x) ( (void*) (((grub_uint8_t*)handler_base) + (x))=
 )
> +#define INT13H_TONEWADDR(x) INT13H_REBASE( INT13H_OFFSET( x ) )
> +
> +/* Int13h handler installer - reserves conventional memory for the handl=
er,
> +   copies it over and sets the IVT entry for int13h.=20=20
> +   This code rests on the assumption that GRUB does not activate any kin=
d of
> +   memory mapping apart from identity paging, since it accesses realmode
> +   structures by their absolute addresses, like the IVT at 0 or the BDA =
at
> +   0x400; and transforms a pmode pointer into a rmode seg:off far ptr.  =
*/
> +static grub_err_t
> +install_int13_handler (void)
> +{
> +  grub_size_t entries =3D 0;
> +  drivemap_node_t *curentry =3D drivemap;
> +  while (curentry)  /* Count entries to prepare a contiguous map block. =
 */

...

> +    {
> +      entries++;
> +      curentry =3D curentry->next;
> +    }
> +  if (0 =3D=3D entries)

I know this is what you prefer, but can you change this nevertheless?

> +    {
> +      grub_dprintf (MODNAME, "No drives marked as remapped, installation=
 of"
> +                  "an int13h handler is not required.");
> +      return GRUB_ERR_NONE;  /* No need to install the int13h handler.  =
*/
> +    }
> +  else
> +    {
> +      grub_dprintf (MODNAME, "Installing int13h handler...\n");
> +      grub_uint32_t *ivtslot =3D (grub_uint32_t*)0x0000004c;
> +=20=20=20=20=20=20
> +      /* Save the pointer to the old int13h handler.  */
> +      grub_drivemap_int13_oldhandler =3D *ivtslot;
> +      grub_dprintf (MODNAME, "Old int13 handler at %04x:%04x\n",
> +                  (grub_drivemap_int13_oldhandler >> 16) & 0x0ffff,
> +                  grub_drivemap_int13_oldhandler & 0x0ffff);
> +
> +      /* Reserve a section of conventional memory as "BIOS memory" for h=
andler:
> +         BDA offset 0x13 contains the top of such memory.  */
> +      grub_uint16_t *bpa_freekb =3D (grub_uint16_t*)0x00000413;
> +      grub_dprintf (MODNAME, "Top of conventional memory: %u KiB\n", *bp=
a_freekb);
> +      grub_size_t total_size =3D grub_drivemap_int13_size
> +                            + (entries + 1) * sizeof(int13map_node_t);
> +      grub_uint16_t payload_sizekb =3D (total_size >> 10) +
> +                                    (((total_size % 1024) =3D=3D 0) ? 0 =
: 1);
> +      if ((*bpa_freekb - payload_sizekb) < MIN_FREE_MEM_KB)
> +        return grub_error (GRUB_ERR_OUT_OF_MEMORY, "refusing to install"
> +                           "int13 handler, not enough free memory after"=
);
> +      grub_dprintf (MODNAME, "Payload is %u b long, reserving %u Kb\n",
> +					total_size, payload_sizekb);
> +      *bpa_freekb -=3D payload_sizekb;
> +
> +      /* Copy int13h handler chunk to reserved area.  */
> +      grub_uint8_t *handler_base =3D (grub_uint8_t*)(*bpa_freekb << 10);
> +      grub_dprintf (MODNAME, "Copying int13 handler to: %p\n", handler_b=
ase);
> +      grub_memcpy (handler_base, &grub_drivemap_int13_handler_base,
> +                   grub_drivemap_int13_size);
> +
> +      /* Copy the mappings to the reserved area.  */
> +      curentry =3D drivemap;
> +      grub_size_t i;
> +      int13map_node_t *handler_map =3D (int13map_node_t*)
> +                      INT13H_TONEWADDR (&grub_drivemap_int13_mapstart);
> +      grub_dprintf (MODNAME, "Target map at %p, copying mappings...\n", =
handler_map);
> +      for (i =3D 0; i < entries && curentry; i++, curentry =3D curentry-=
>next)
> +        {
> +          handler_map[i].disknum =3D curentry->newdrive;
> +          handler_map[i].mapto =3D curentry->redirto;
> +          grub_dprintf (MODNAME, "\t#%d: 0x%02x <- 0x%02x\n", i,
> +						handler_map[i].disknum, handler_map[i].mapto);
> +        }
> +      /* Signal end-of-map.  */
> +      handler_map[i].disknum =3D 0;
> +      handler_map[i].mapto =3D 0;
> +      grub_dprintf (MODNAME, "\t#%d: 0x%02x <- 0x%02x (end)\n", i,
> +					handler_map[i].disknum, handler_map[i].mapto);
> +
> +      /* Install our function as the int13h handler in the IVT.  */
> +      grub_uint32_t ivtentry =3D ((grub_uint32_t)handler_base) << 12; /*=
 Segment address.  */
> +      ivtentry |=3D (grub_uint16_t) INT13H_OFFSET(grub_drivemap_int13_ha=
ndler);
> +      grub_dprintf (MODNAME, "New int13 handler IVT pointer: %04x:%04x\n=
",
> +                  (ivtentry >> 16) & 0x0ffff, ivtentry & 0x0ffff);
> +      *ivtslot =3D ivtentry;
> +=20=20=20=20=20=20
> +      return GRUB_ERR_NONE;
> +    }
> +}
> +
> +GRUB_MOD_INIT (drivemap)
> +{
> +  (void) mod;			/* Stop warning.  */
> +  grub_register_command (MODNAME, grub_cmd_drivemap,
> +                         GRUB_COMMAND_FLAG_BOTH,
> +			                   MODNAME " -s | -r | (hdX) newdrivenum",
> +                         "Manage the BIOS drive mappings", options);
> +  insthandler_hook =3D grub_loader_register_preboot (&install_int13_hand=
ler, 1);
> +}
> +
> +GRUB_MOD_FINI (drivemap)
> +{
> +  grub_loader_unregister_preboot (insthandler_hook);
> +  insthandler_hook =3D 0;
> +  grub_unregister_command (MODNAME);
> +}
> +
> Index: commands/i386/pc/drivemap_int13h.S
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- commands/i386/pc/drivemap_int13h.S	(revisi=C3=B3n: 0)
> +++ commands/i386/pc/drivemap_int13h.S	(revisi=C3=B3n: 0)
> @@ -0,0 +1,118 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 1999,2000,2001,2002,2003,2005,2006,2007,2008 Free Soft=
ware Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +
> +/*
> + * Note: These functions defined in this file may be called from C.
> + *       Be careful of that you must not modify some registers. Quote
> + *       from gcc-2.95.2/gcc/config/i386/i386.h:
> +
> +   1 for registers not available across function calls.
> +   These must include the FIXED_REGISTERS and also any
> +   registers that can be used without being saved.
> +   The latter must include the registers where values are returned
> +   and the register where structure-value addresses are passed.
> +   Aside from that, you can include as many other registers as you like.
> +
> +  ax,dx,cx,bx,si,di,bp,sp,st,st1,st2,st3,st4,st5,st6,st7,arg
> +{  1, 1, 1, 0, 0, 0, 0, 1, 1,  1,  1,  1,  1,  1,  1,  1,  1 }
> + */
> +
> +/*
> + * Note: GRUB is compiled with the options -mrtd and -mregparm=3D3.
> + *       So the first three arguments are passed in %eax, %edx, and %ecx,
> + *       respectively, and if a function has a fixed number of arguments
> + *       and the number if greater than three, the function must return
> + *       with "ret $N" where N is ((the number of arguments) - 3) * 4.
> + */
> +
> +#include <grub/symbol.h>
> +
> +#define GRUB_DRIVEMAP_INT13H_OFFSET(x) ((x) - grub_drivemap_int13_handle=
r_base)
> +
> +/* Copy starts here. When deployed, this label must be segment-aligned */
> +VARIABLE(grub_drivemap_int13_handler_base)
> +
> +VARIABLE(grub_drivemap_int13_oldhandler)
> +  .word 0xdead, 0xbeef
> +/* Drivemap module - INT 13h handler - BIOS HD map */
> +/* We need to use relative addressing, and with CS to top it all, since =
we
> +   must make as few changes to the registers as possible.  IP-relative
> +   addressing like on amd64 would make life way easier here. */
> +.code16
> +FUNCTION(grub_drivemap_int13_handler)
> +  push %bp
> +  mov %sp, %bp
> +  push %ax  /* We'll need it later to determine the used BIOS function */
> +
> +  /* Map the drive number (always in DL?) */
> +  push %ax
> +  push %bx
> +  push %si
> +  mov $GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_mapstart), %bx
> +  xor %si, %si
> +1:movw %cs:(%bx,%si), %ax
> +  cmp %ah, %al
> +  jz 3f /* DRV=3DDST =3D> map end - drive not remapped, leave DL as-is */
> +  cmp %dl, %al
> +  jz 2f /* Found - drive remapped, modify DL */
> +  add $2, %si
> +  jmp 1b /* Not found, but more remaining, loop  */
> +2:mov %ah, %dl
> +3:pop %si
> +  pop %bx
> +  xchgw %ax, -4(%bp) /* Recover the old AX and save the map entry for la=
ter */
> +=20=20
> +  push %bp
> +  /* Simulate interrupt call: push flags and do a far call in order to s=
et
> +     the stack the way the old handler expects it so that its iret works=
 */
> +  push 6(%bp)
> +  movw (%bp), %bp  /* Restore the caller BP (is this needed and/or sensi=
ble?) */
> +  lcall *%cs:GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_oldhandler)
> +  pop %bp /* The pushed flags were removed by iret */
> +  /* Set the saved flags to what the int13h handler returned */
> +  push %ax
> +  pushf
> +  pop %ax
> +  movw %ax, 6(%bp)
> +  pop %ax
> +
> +  /* Reverse map any returned drive number if the data returned includes=
 it.=20=20
> +     The only func that does this seems to be origAH =3D 0x08, but many =
BIOS
> +     refs say retDL =3D # of drives connected.  However, the GRUB Legacy=
 code
> +     treats this as the _drive number_ and "undoes" the remapping.  Thus,
> +     this section has been disabled for testing if it's required */
> +#  cmpb $0x08, -1(%bp) /* Caller's AH */
> +#  jne 4f
> +#  xchgw %ax, -4(%bp) /* Map entry used */
> +#  cmp %ah, %al  /* DRV=3DDST =3D> drive not remapped */
> +#  je 4f
> +#  mov %ah, %dl  /* Undo remap */
> +
> +4:mov %bp, %sp
> +  pop %bp
> +  iret
> +/* This label MUST be at the end of the copied block, since the installe=
r code
> +   reserves additional space for mappings at runtime and copies them ove=
r it */
> +.align 2
> +VARIABLE(grub_drivemap_int13_mapstart)
> +/* Copy stops here */
> +.code32
> +VARIABLE(grub_drivemap_int13_size)
> +  .word GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_size)
> +
> Index: conf/i386-pc.rmk
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- conf/i386-pc.rmk	(revisi=C3=B3n: 1766)
> +++ conf/i386-pc.rmk	(copia de trabajo)
> @@ -158,7 +158,7 @@
>  	vbe.mod vbetest.mod vbeinfo.mod video.mod gfxterm.mod \
>  	videotest.mod play.mod bitmap.mod tga.mod cpuid.mod serial.mod	\
>  	ata.mod vga.mod memdisk.mod jpeg.mod png.mod pci.mod lspci.mod \
> -	aout.mod _bsd.mod bsd.mod
> +	aout.mod _bsd.mod bsd.mod drivemap.mod
>=20=20
>  # For biosdisk.mod.
>  biosdisk_mod_SOURCES =3D disk/i386/pc/biosdisk.c
> @@ -325,4 +325,11 @@
>  bsd_mod_CFLAGS =3D $(COMMON_CFLAGS)
>  bsd_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
>=20=20
> +# For drivemap.mod.
> +drivemap_mod_SOURCES =3D commands/i386/pc/drivemap.c \
> +                       commands/i386/pc/drivemap_int13h.S
> +drivemap_mod_ASFLAGS =3D $(COMMON_ASFLAGS)
> +drivemap_mod_CFLAGS =3D $(COMMON_CFLAGS)
> +drivemap_mod_LDFLAGS =3D $(COMMON_LDFLAGS)
> +
>  include $(srcdir)/conf/common.mk
> Index: include/grub/loader.h
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- include/grub/loader.h	(revisi=C3=B3n: 1766)
> +++ include/grub/loader.h	(copia de trabajo)
> @@ -37,6 +37,22 @@
>  /* Unset current loader, if any.  */
>  void EXPORT_FUNC(grub_loader_unset) (void);
>=20=20
> +typedef struct hooklist_node *grub_preboot_hookid;
> +
> +/* Register a function to be called before the boot hook.  Returns an id=
 that
> +   can be later used to unregister the preboot (i.e. on module unload). =
 If
> +   abort_on_error is set, the boot sequence will abort if any of the reg=
istered
> +   functions return anything else than GRUB_ERR_NONE.
> +   On error, the return value will compare equal to 0 and the error info=
rmation
> +   will be available in errno and errmsg.  However, if the call is succe=
ssful
> +   those variables are _not_ modified. */

No need to mention errmsg, it's internal to GRUB.  As for errno (which
is grub_errno, actually) it does not need to be mentioned, otherwise
we would have to do so everywhere.  Please capitalize HOOK and
ABORT_ON_ERROR in the comments above.

> +grub_preboot_hookid EXPORT_FUNC(grub_loader_register_preboot)
> +           (grub_err_t (*hook) (void), int abort_on_error);
> +
> +/* Unregister a preboot hook by the id returned by loader_register_prebo=
ot.
> +   This functions becomes a no-op if no such function is registered */
> +void EXPORT_FUNC(grub_loader_unregister_preboot) (grub_preboot_hookid id=
);
> +
>  /* Call the boot hook in current loader. This may or may not return,
>     depending on the setting by grub_loader_set.  */

Nitpick: "loader.  This..."

>  grub_err_t EXPORT_FUNC(grub_loader_boot) (void);
> Index: kern/loader.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- kern/loader.c	(revisi=C3=B3n: 1766)
> +++ kern/loader.c	(copia de trabajo)
> @@ -61,11 +61,82 @@
>    grub_loader_loaded =3D 0;
>  }
>=20=20
> +struct hooklist_node
> +{
> +  grub_err_t (*hook) (void);
> +  int abort_on_error;
> +  struct hooklist_node *next;
> +};
> +
> +static struct hooklist_node *preboot_hooks =3D 0;
> +
> +grub_preboot_hookid
> +grub_loader_register_preboot(grub_err_t (*hook) (void), int abort_on_err=
or)
> +{
> +  if (!hook)
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, "preboot hook must not be NULL"=
);
> +      return 0;
> +    }
> +  grub_preboot_hookid newentry =3D grub_malloc (sizeof (struct hooklist_=
node));

Mixed declarations/code.

> +  if (!newentry)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot alloc a hookinfo struc=
ture");
> +      return 0;
> +    }
> +  else
> +    {
> +      newentry->hook =3D hook;
> +      newentry->abort_on_error =3D abort_on_error;
> +      newentry->next =3D preboot_hooks;
> +      preboot_hooks =3D newentry;
> +      return newentry;
> +    }
> +}
> +
> +void
> +grub_loader_unregister_preboot(grub_preboot_hookid id)

"preboot (grub"

> +{
> +  grub_preboot_hookid entry =3D 0;
> +  grub_preboot_hookid search =3D preboot_hooks;
> +  grub_preboot_hookid previous =3D 0;
> +
> +  if (0 =3D=3D id)
> +    return;

...

> +  while (search)
> +    {
> +      if (search =3D=3D id)
> +        {
> +          entry =3D search;
> +          break;
> +        }
> +      previous =3D search;
> +      search =3D search->next;
> +    }
> +  if (entry) /* Found */

...

> +    {
> +      if (previous)
> +        previous->next =3D entry->next;
> +      else preboot_hooks =3D entry->next; /* Entry was head of list */
> +      grub_free (entry);
> +    }
> +}
> +
>  grub_err_t
>  grub_loader_boot (void)
>  {
>    if (! grub_loader_loaded)
>      return grub_error (GRUB_ERR_NO_KERNEL, "no loaded kernel");
> +=20=20
> +  grub_preboot_hookid entry =3D preboot_hooks;

Mixed declarations/code.

> +  while (entry)
> +    {
> +      grub_err_t possible_error =3D entry->hook();
> +      if (possible_error !=3D GRUB_ERR_NONE && entry->abort_on_error)
> +        return possible_error;
> +      entry =3D entry->next;
> +    }
>=20=20
>    if (grub_loader_noreturn)
>      grub_machine_fini ();
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



