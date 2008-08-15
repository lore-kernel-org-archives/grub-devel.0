Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KU5Fg-0004K3-Fo
	for mharc-grub-devel@gnu.org; Fri, 15 Aug 2008 15:46:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KU5Ff-0004Jv-Q5
	for grub-devel@gnu.org; Fri, 15 Aug 2008 15:46:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KU5Fe-0004J0-SP
	for grub-devel@gnu.org; Fri, 15 Aug 2008 15:46:23 -0400
Received: from [199.232.76.173] (port=37318 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KU5Fe-0004It-CM
	for grub-devel@gnu.org; Fri, 15 Aug 2008 15:46:22 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:56721 helo=jenni2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KU5Fd-0007kK-Q6
	for grub-devel@gnu.org; Fri, 15 Aug 2008 15:46:22 -0400
Received: from [127.0.0.1] (88.193.32.97) by jenni2.inet.fi (8.5.014)
	id 489066C500AC216C for grub-devel@gnu.org;
	Fri, 15 Aug 2008 22:46:20 +0300
Message-ID: <48A5DD13.5050903@nic.fi>
Date: Fri, 15 Aug 2008 22:46:27 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1218684975.8757.139.camel@localhost>
	<48A4589D.3040902@nic.fi>	<bda1cfca0808140938n67e00fa2p844b21aec918f8aa@mail.gmail.com>	<20080814180005.GB5614@thorin>
	<1218749362.19647.20.camel@localhost>	<48A5AF50.2040906@nic.fi>
	<1218819798.2510.13.camel@localhost>	<48A5B96D.7040209@nic.fi>
	<1218823154.2510.23.camel@localhost>	<48A5CC71.3020508@nic.fi>
	<1218827894.2510.51.camel@localhost>
In-Reply-To: <1218827894.2510.51.camel@localhost>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [RFC] Platform information services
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
X-List-Received-Date: Fri, 15 Aug 2008 19:46:23 -0000

Javier Mart=EDn wrote:
> I take that by "convenient to use" and your earlier "code safety"
> reference, you imply a function that returns a typed pointer to the
> structure, like "bda* var =3D grub_getbda();" in i386-pc, so that field=
s
> of such struct can be directly accessed by var->free_mem_kb.
>=20
> However, this requires that a function is created for each firmware
> structure that is deemed interesting by GRUB developers. In this
> proposal, only one (very lightweight) function is created and then IDs
> are defined for the structs. WRT "code safety", malloc and friends also
> return a void* that you have to cast, so nothing new under the sky.

In your case there is really no change.

You create new switch branch (which is most likely implemented by
function somewhere).

In order to access this void * you have to know its contents. Why not
use structure to define its contents where viable?

When using malloc() you know that memory returned is not formatted in
anyway. Therefore it is safe to cast.

You just want to make it more complex that it needs to be in my eyes.

>> You have still not provided a single GOOD example where this would be
>> used AND would provide some ADDED VALUE. Unless you provide a convinci=
ng
>> one (while I pretty much doubt) I do not see this feature to be in our
>> official tree.
> An use case would be in the proposed drivemap module, in the function
> installing an interrupt handler in the real-mode IVT: instead of the
> current code with magic addresses,
>=20
> /* Real mode IVT slot (seg:off far pointer) for interrupt 0x13.  */
> grub_uint32_t *ivtslot =3D (grub_uint32_t*)0x0000004c;
>=20
> The module could be like this:
>=20
> /* Real mode IVT slot (seg:off far pointer) for interrupt 0x13.  */
> grub_uint32_t *ivtslot =3D 19 +
> (grub_uint32_t*)grub_machine_get_fwstruct(GRUB_I386_PC_IVT);

The better way that complies with all your error cases provided:

grub_ivt_entry_t *entry;
entry =3D grub_get_ivt_entry(0x13);
*entry =3D new_value;

of course grub_ivt_entry_t could be renamed to be something like
grub_realmode_addr_t.

=2E


